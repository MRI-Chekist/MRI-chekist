#!/usr/bin/env python3
"""Russian localisation helper for MRI-chekist (RMC-14 fork).

  python ru_loc.py import-corvax PATH   copy matching Russian strings from a space-syndicate/space-station-14 checkout
  python ru_loc.py todo [--out DIR]     write English strings that still have no Russian, as .ftl batches
  python ru_loc.py apply FILE.ftl...    merge translated .ftl batches into Resources/Locale/ru-RU
  python ru_loc.py descs [--out TSV]    unique English descriptions of translated entities, to fill in
  python ru_loc.py apply-descs TSV...   put the filled-in descriptions on every entity with that English text
  python ru_loc.py check                validate ru-RU against en-US
  python ru_loc.py stats                how much is translated

ru-RU is regenerated from scratch on every import/apply: messages go to the file with the same path as in en-US,
entity names go to ru-RU/ss14-ru/prototypes/<prototype path>.ftl. Hand edits in ru-RU are kept: existing files
are read first and win over anything imported.

Needs: pip install fluent.syntax pyyaml
"""

import argparse
import fnmatch
import json
import os
import re
import sys
from collections import OrderedDict, defaultdict

import yaml
from fluent.syntax import FluentParser, FluentSerializer, ast
from fluent.syntax.visitor import Visitor

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
LOCALE = os.path.join(ROOT, "Resources", "Locale")
PROTOS = os.path.join(ROOT, "Resources", "Prototypes")
EN = os.path.join(LOCALE, "en-US")
RU = os.path.join(LOCALE, "ru-RU")
# Engine strings (zzzz-the and other grammar helpers, controls, commands) live in the engine,
# their Russian goes to ru-RU/robust-toolbox like in Corvax.
ENGINE_EN = os.path.join(ROOT, "RobustToolbox", "Resources", "Locale", "en-US")
ENGINE_DIR = "robust-toolbox"
ENT_DIR = os.path.join("ss14-ru", "prototypes")
TERMS_FILE = os.path.join("_MRI", "terms.ftl")

# Functions registered for ru-RU (engine + ContentLocalizationManager + RMCLocalizationManager).
# MAKEPLURAL and MANY exist only for en-US.
RU_FUNCTIONS = {
    "ATTRIB", "CAPITALIZE", "CONJUGATE-BASIC", "CONJUGATE-BE", "CONJUGATE-HAVE", "COUNTER", "DAT-OBJ",
    "ENERGYWATTHOURS", "GENDER", "GENITIVE", "INDEFINITE", "LOC", "NATURALFIXED", "NATURALPERCENT", "NUMBER",
    "OBJECT", "PLAYTIME", "POSS-ADJ", "POSS-PRONOUN", "POWERJOULES", "POWERWATTS", "PRESSURE", "PROPER",
    "REFLEXIVE", "SUBJECT", "THE", "TOSTRING", "UNITS",
}

PARSER = FluentParser(with_spans=False)
SERIALIZER = FluentSerializer()


# ---------------------------------------------------------------- fluent helpers

def read_text(path):
    with open(path, encoding="utf-8-sig") as f:
        return f.read()


def parse_ftl(path):
    """Returns (entries, junk) where entries is an ordered list of Message/Term."""
    res = PARSER.parse(read_text(path))
    entries, junk = [], []
    for e in res.body:
        if isinstance(e, (ast.Message, ast.Term)):
            entries.append(e)
        elif isinstance(e, ast.Junk):
            junk.append(e)
    return entries, junk


def key_of(entry):
    return ("-" if isinstance(entry, ast.Term) else "") + entry.id.name


def serialize(entry):
    return SERIALIZER.serialize_entry(entry)


def norm(entry):
    """English text of an entry, comments and whitespace ignored, for 'did the source change' checks."""
    if entry is None:
        return None
    clone = entry.clone()
    clone.comment = None
    return re.sub(r"\s+", " ", serialize(clone)).strip()


class RefCollector(Visitor):
    def __init__(self):
        super().__init__()
        self.messages, self.terms, self.functions, self.variables = set(), set(), set(), set()

    def visit_MessageReference(self, node):
        self.messages.add(node.id.name)
        self.generic_visit(node)

    def visit_TermReference(self, node):
        self.terms.add("-" + node.id.name)
        self.generic_visit(node)

    def visit_FunctionReference(self, node):
        self.functions.add(node.id.name)
        self.generic_visit(node)

    def visit_VariableReference(self, node):
        self.variables.add(node.id.name)
        self.generic_visit(node)


def refs(entry):
    c = RefCollector()
    c.visit(entry)
    return c


def walk_ftl(base):
    for dp, _, fn in os.walk(base):
        for f in sorted(fn):
            if f.endswith(".ftl"):
                full = os.path.join(dp, f)
                yield os.path.relpath(full, base), full


def load_locale(base, warn=True):
    """key -> (relpath, entry), plus per-file key order."""
    entries, order = {}, OrderedDict()
    if not os.path.isdir(base):
        return entries, order
    for rel, full in walk_ftl(base):
        items, junk = parse_ftl(full)
        if junk and warn:
            print(f"  ! {os.path.relpath(full, ROOT)}: {len(junk)} unparsable block(s)", file=sys.stderr)
        order[rel] = []
        for e in items:
            k = key_of(e)
            if k not in entries:
                entries[k] = (rel, e)
                order[rel].append(k)
    return entries, order


# ---------------------------------------------------------------- prototypes

class _Loader(yaml.SafeLoader):
    pass


_Loader.add_multi_constructor("!", lambda loader, suffix, node: None)


def load_entities(proto_root):
    """id -> dict(parents, name, desc, suffix, abstract, rel)"""
    ents = {}
    for dp, _, fn in os.walk(proto_root):
        for f in fn:
            if not f.endswith((".yml", ".yaml")):
                continue
            full = os.path.join(dp, f)
            try:
                docs = yaml.load(read_text(full), Loader=_Loader)
            except yaml.YAMLError:
                continue
            if not isinstance(docs, list):
                continue
            rel = os.path.relpath(full, proto_root)
            for d in docs:
                if not isinstance(d, dict) or d.get("type") != "entity" or "id" not in d:
                    continue
                parents = d.get("parent") or []
                if isinstance(parents, str):
                    parents = [parents]
                ents[str(d["id"])] = {
                    "parents": [str(p) for p in parents],
                    "name": d.get("name"),
                    "desc": d.get("description"),
                    "suffix": d.get("suffix"),
                    "abstract": bool(d.get("abstract")),
                    "rel": rel,
                }
    return ents


def effective(ents, eid, field, seen=None):
    seen = seen or set()
    if eid in seen or eid not in ents:
        return None
    seen.add(eid)
    e = ents[eid]
    if e[field] is not None:
        return str(e[field])
    for p in e["parents"]:
        v = effective(ents, p, field, seen)
        if v is not None:
            return v
    return None


def english_pair(ents, eid):
    name = effective(ents, eid, "name") or ""
    desc = effective(ents, eid, "desc") or ""
    return re.sub(r"\s+", " ", name).strip(), re.sub(r"\s+", " ", desc).strip()


def ent_rel(proto_rel):
    base = os.path.splitext(proto_rel)[0].lower()
    return os.path.join(ENT_DIR, base + ".ftl")


def fluent_escape(text):
    """Plain text -> Fluent pattern source."""
    text = text.replace("{", '{"{"}').replace("}", '{"}"}')
    if text[:1] in ("[", "*", "."):
        text = '{"' + text[0] + '"}' + text[1:]
    return text


def make_ent(eid, name_pattern, desc_pattern, suffix_pattern=None):
    attrs = []
    if desc_pattern is not None:
        attrs.append(ast.Attribute(ast.Identifier("desc"), desc_pattern))
    if suffix_pattern is not None:
        attrs.append(ast.Attribute(ast.Identifier("suffix"), suffix_pattern))
    return ast.Message(ast.Identifier("ent-" + eid), name_pattern, attrs)


def text_pattern(text):
    res = PARSER.parse("x = " + fluent_escape(text) + "\n")
    return res.body[0].value


# ---------------------------------------------------------------- store / writer

class Store:
    """All Russian entries we keep, by key."""

    def __init__(self):
        self.en, self.en_order = load_locale(EN)
        engine, engine_order = load_locale(ENGINE_EN, warn=False)
        for rel, keys in engine_order.items():
            rel = os.path.join(ENGINE_DIR, rel)
            self.en_order[rel] = [k for k in keys if k not in self.en]
            for k in self.en_order[rel]:
                self.en[k] = (rel, engine[k][1])
        self.ru = {}
        existing, _ = load_locale(RU)
        for k, (_, e) in existing.items():
            self.ru[k] = e
        self.ents = load_entities(PROTOS)

    def write(self):
        files = defaultdict(list)
        placed = set()
        for rel, keys in self.en_order.items():
            for k in keys:
                if k in self.ru and not k.startswith("ent-"):
                    files[rel].append(self.ru[k])
                    placed.add(k)
        for k, e in sorted(self.ru.items()):
            if k in placed:
                continue
            if k.startswith("ent-") and k[4:] in self.ents:
                files[ent_rel(self.ents[k[4:]]["rel"])].append(e)
            elif k.startswith("-"):
                files[TERMS_FILE].append(e)
            else:
                files[os.path.join("_MRI", "orphans.ftl")].append(e)
        for rel, _ in list(walk_ftl(RU)) if os.path.isdir(RU) else []:
            os.remove(os.path.join(RU, rel))
        for rel, items in files.items():
            path = os.path.join(RU, rel)
            os.makedirs(os.path.dirname(path), exist_ok=True)
            with open(path, "w", encoding="utf-8", newline="\n") as f:
                f.write("".join(serialize(e) for e in items))
        for dp, dn, fn in sorted(os.walk(RU), key=lambda x: -len(x[0])):
            if not dn and not fn and dp != RU:
                os.rmdir(dp)
        return len(files)


def drop_unresolvable(store, candidates, en):
    """Drop candidates that use unknown functions, extra variables or references we will not have."""
    changed = True
    while changed:
        changed = False
        for k in list(candidates):
            r = refs(candidates[k])
            bad = r.functions - RU_FUNCTIONS
            en_entry = en.get(k)
            if en_entry is not None and not k.startswith("ent-"):
                bad |= r.variables - refs(en_entry[1]).variables
            missing = {m for m in r.messages | r.terms if m not in store.ru and m not in candidates}
            if bad or missing:
                del candidates[k]
                changed = True


# ---------------------------------------------------------------- commands

def cmd_import_corvax(args):
    corvax = os.path.abspath(args.path)
    store = Store()
    c_en, _ = load_locale(os.path.join(corvax, "Resources", "Locale", "en-US"), warn=False)
    c_ru, _ = load_locale(os.path.join(corvax, "Resources", "Locale", "ru-RU"), warn=False)
    print(f"en-US keys: {len(store.en)}, corvax en/ru: {len(c_en)}/{len(c_ru)}")

    cand, changed = {}, 0
    for k, (rel, e) in store.en.items():
        if k in store.ru or k not in c_ru:
            continue
        # Corvax keeps no English copy of engine strings, those are taken by key
        if rel.startswith(ENGINE_DIR + os.sep) and k not in c_en:
            cand[k] = c_ru[k][1]
            continue
        # accent word lists are Russian replacement pairs, not translations of the English pairs
        if k.startswith("accent-"):
            cand[k] = c_ru[k][1]
            continue
        if k not in c_en or norm(c_en[k][1]) != norm(e):
            changed += 1
            continue
        cand[k] = c_ru[k][1]
    # terms the Russian strings lean on
    for _ in range(5):
        need = set()
        for e in cand.values():
            need |= {t for t in refs(e).terms if t not in store.ru and t not in cand}
        if not need:
            break
        for t in need:
            if t in c_ru:
                cand[t] = c_ru[t][1]
    before = len(cand)
    drop_unresolvable(store, cand, store.en)
    print(f"messages: {len(cand)} imported, {before - len(cand)} dropped (functions/variables/refs), "
          f"{changed} skipped because the English text differs")
    store.ru.update(cand)

    # entity names
    c_ents = load_entities(os.path.join(corvax, "Resources", "Prototypes"))
    c_ent_msgs = {k: e for k, (_, e) in c_ru.items() if k.startswith("ent-")}

    def resolve(pattern, depth=0):
        if pattern is None or depth > 10:
            return pattern
        els = pattern.elements
        if len(els) == 1 and isinstance(els[0], ast.Placeable) and isinstance(els[0].expression, ast.MessageReference):
            ref = els[0].expression
            target = c_ent_msgs.get(ref.id.name)
            if target is None:
                return None
            if ref.attribute is None:
                return resolve(target.value, depth + 1)
            for a in target.attributes:
                if a.id.name == ref.attribute.name:
                    return resolve(a.value, depth + 1)
            return None
        return pattern

    def attr(msg, name):
        for a in msg.attributes:
            if a.id.name == name:
                return a.value
        return None

    got = skipped = 0
    for eid, ent in store.ents.items():
        key = "ent-" + eid
        if ent["abstract"] or key in store.ru or key not in c_ent_msgs or eid not in c_ents:
            continue
        en_name, en_desc = english_pair(store.ents, eid)
        if not en_name and not en_desc:
            continue
        if english_pair(c_ents, eid) != (en_name, en_desc):
            skipped += 1
            continue
        msg = c_ent_msgs[key]
        name = resolve(msg.value)
        desc = resolve(attr(msg, "desc"))
        suffix = resolve(attr(msg, "suffix"))
        if (en_name and name is None) or (en_desc and desc is None):
            skipped += 1
            continue
        e = make_ent(eid, name or text_pattern(en_name), desc if en_desc else None, suffix)
        if refs(e).messages or refs(e).terms or refs(e).functions - RU_FUNCTIONS:
            skipped += 1
            continue
        store.ru[key] = e
        got += 1
    print(f"entities: {got} imported, {skipped} skipped (English differs or no clean Russian)")
    print(f"wrote {store.write()} files into {os.path.relpath(RU, ROOT)}")


def keep_english():
    """en-US file patterns that stay English on purpose (names, English-only word filters)."""
    path = os.path.join(os.path.dirname(__file__), "keep-english.txt")
    if not os.path.exists(path):
        return []
    lines = [l.strip() for l in read_text(path).splitlines()]
    return [l for l in lines if l and not l.startswith("#")]


def is_kept_english(rel, patterns, key=None):
    """Patterns match the en-US file path; patterns starting with key: match the message key."""
    rel = rel.replace(os.sep, "/")
    for p in patterns:
        if p.startswith("key:"):
            if key is not None and fnmatch.fnmatch(key, p[4:]):
                return True
        elif fnmatch.fnmatch(rel, p):
            return True
    return False


def todo_entries(store):
    """(group, key, english entry) for everything untranslated; entities deduplicated by English text."""
    out = []
    keep = keep_english()
    for rel, keys in store.en_order.items():
        for k in keys:
            if k not in store.ru and not is_kept_english(rel, keep, k):
                out.append((rel, k, store.en[k][1]))
    by_text = OrderedDict()
    for eid, ent in sorted(store.ents.items(), key=lambda x: x[1]["rel"]):
        if ent["abstract"] or ("ent-" + eid) in store.ru:
            continue
        pair = english_pair(store.ents, eid)
        if not pair[0] and not pair[1]:
            continue
        by_text.setdefault(pair, []).append(eid)
    for (name, desc), ids in by_text.items():
        e = make_ent(ids[0], text_pattern(name) if name else text_pattern(ids[0]),
                     text_pattern(desc) if desc else None)
        if len(ids) > 1:
            e.comment = ast.Comment("same text: " + " ".join(ids[1:]))
        out.append((ent_rel(store.ents[ids[0]]["rel"]), "ent-" + ids[0], e))
    return out


def cmd_todo(args):
    store = Store()
    items = todo_entries(store)
    os.makedirs(args.out, exist_ok=True)
    groups = defaultdict(list)
    for rel, k, e in items:
        groups[rel].append(e)
    index = []
    for rel, es in groups.items():
        name = rel.replace(os.sep, "__")
        with open(os.path.join(args.out, name), "w", encoding="utf-8", newline="\n") as f:
            f.write("".join(serialize(e) for e in es))
        words = sum(len(re.findall(r"[A-Za-z]{2,}", serialize(e))) for e in es)
        index.append((rel, len(es), words))
    with open(os.path.join(args.out, "_index.json"), "w", encoding="utf-8") as f:
        json.dump(index, f, ensure_ascii=False, indent=0)
    print(f"{len(items)} untranslated entries in {len(groups)} files -> {args.out}")


def cmd_apply(args):
    store = Store()
    todo = {k: e for _, k, e in todo_entries(store)}
    added = 0
    for path in args.files:
        items, junk = parse_ftl(path)
        if junk:
            for j in junk:
                print(f"  ! {path}: cannot parse: {j.content.strip()[:80]}", file=sys.stderr)
        for e in items:
            k = key_of(e)
            e.comment = None
            if k.startswith("ent-"):
                eid = k[4:]
                if eid not in store.ents:
                    print(f"  ! {path}: unknown entity {eid}", file=sys.stderr)
                    continue
                same = [eid]
                src = todo.get(k)
                if src is not None and src.comment is not None:
                    same += src.comment.content.replace("same text:", "").split()
                for other in same:
                    clone = e.clone()
                    clone.id = ast.Identifier("ent-" + other)
                    store.ru["ent-" + other] = clone
                    added += 1
            else:
                if k not in store.en and not k.startswith("-"):
                    print(f"  ! {path}: {k} is not in en-US, skipped", file=sys.stderr)
                    continue
                store.ru[k] = e
                added += 1
    print(f"applied {added} entries, wrote {store.write()} files")


def cmd_check(args):
    store = Store()
    errors, warnings = [], []
    seen = {}
    for rel, full in walk_ftl(RU) if os.path.isdir(RU) else []:
        items, junk = parse_ftl(full)
        for j in junk:
            errors.append(f"{rel}: cannot parse: {j.content.strip()[:80]}")
        for e in items:
            k = key_of(e)
            if k in seen:
                errors.append(f"{rel}: {k} also defined in {seen[k]}")
            seen[k] = rel
            r = refs(e)
            for fn in r.functions - RU_FUNCTIONS:
                errors.append(f"{rel}: {k} uses {fn}(), not available in ru-RU")
            for m in r.messages | r.terms:
                if m not in store.ru:
                    errors.append(f"{rel}: {k} refers to {m}, which has no Russian")
            if k.startswith("ent-"):
                if k[4:] not in store.ents:
                    warnings.append(f"{rel}: {k} has no prototype")
                continue
            if k.startswith("-"):
                continue
            if k not in store.en:
                warnings.append(f"{rel}: {k} is not in en-US")
                continue
            extra = r.variables - refs(store.en[k][1]).variables
            if extra:
                errors.append(f"{rel}: {k} uses {', '.join('$' + v for v in sorted(extra))} that en-US never gets")
    for w in warnings[:40]:
        print("warning:", w)
    for e in errors[:200]:
        print("ERROR:", e)
    print(f"{len(seen)} entries, {len(errors)} errors, {len(warnings)} warnings")
    return 1 if errors else 0


def cmd_stats(args):
    store = Store()
    keep = keep_english()
    kept = {k for k, (rel, _) in store.en.items() if is_kept_english(rel, keep, k)}
    msg_total = len(store.en) - len(kept)
    msg_done = sum(1 for k in store.en if k in store.ru and k not in kept)
    print(f"kept English on purpose (keep-english.txt): {len(kept)} messages")
    ents = [eid for eid, e in store.ents.items() if not e["abstract"] and any(english_pair(store.ents, eid))]
    ent_done = sum(1 for eid in ents if "ent-" + eid in store.ru)
    print(f"messages: {msg_done}/{msg_total} ({100 * msg_done // max(msg_total, 1)}%)")
    print(f"entities: {ent_done}/{len(ents)} ({100 * ent_done // max(len(ents), 1)}%)")
    with_desc = sum(1 for eid in ents if "ent-" + eid in store.ru and english_pair(store.ents, eid)[1])
    no_desc = sum(1 for _ in missing_descs(store))
    print(f"descriptions: {with_desc - no_desc}/{with_desc} ({100 * (with_desc - no_desc) // max(with_desc, 1)}%)")


def plain_text(entry):
    """Text of a message that is a single line of plain text without attributes, else None."""
    if not isinstance(entry, ast.Message) or entry.attributes or entry.value is None:
        return None
    els = entry.value.elements
    if len(els) != 1 or not isinstance(els[0], ast.TextElement) or "\n" in els[0].value:
        return None
    return els[0].value.strip()


def untranslated_plain(store, key_re):
    keep = keep_english()
    rx = re.compile(key_re)
    for k, (rel, e) in store.en.items():
        if k in store.ru or not rx.search(k) or is_kept_english(rel, keep, k):
            continue
        text = plain_text(e)
        if text:
            yield k, text


def cmd_unique(args):
    store = Store()
    counts = defaultdict(int)
    for _, text in untranslated_plain(store, args.keys):
        counts[text] += 1
    with open(args.out, "w", encoding="utf-8", newline="\n") as f:
        for text in sorted(counts):
            f.write(f"{text}\t\n")
    print(f"{sum(counts.values())} messages, {len(counts)} unique texts -> {args.out}")


def cmd_apply_tsv(args):
    store = Store()
    table = {}
    for path in args.files:
        for line in read_text(path).splitlines():
            if "\t" not in line:
                continue
            en, ru = line.split("\t", 1)
            if en.strip() and ru.strip():
                table[en.strip()] = ru.strip()
    added = 0
    for k, text in list(untranslated_plain(store, args.keys)):
        if text in table:
            store.ru[k] = ast.Message(ast.Identifier(k), text_pattern(table[text]))
            added += 1
    print(f"applied {added} messages from {len(table)} texts, wrote {store.write()} files")


def missing_descs(store):
    """(entity id, English description) of translated entities that still show the English description.

    The engine reads .desc only from the entity's own ent-<id> entry, so every entity needs its own line."""
    for eid, ent in sorted(store.ents.items(), key=lambda x: x[1]["rel"]):
        e = store.ru.get("ent-" + eid)
        if ent["abstract"] or e is None or any(a.id.name == "desc" for a in e.attributes):
            continue
        desc = english_pair(store.ents, eid)[1]
        if desc:
            yield eid, desc


def cmd_descs(args):
    store = Store()
    rx = re.compile(args.files)
    seen = OrderedDict()
    for eid, desc in missing_descs(store):
        if rx.search(store.ents[eid]["rel"].replace(os.sep, "/")):
            seen.setdefault(desc, []).append(eid)
    with open(args.out, "w", encoding="utf-8", newline="\n") as f:
        for desc, ids in seen.items():
            rel = store.ents[ids[0]]["rel"].replace(os.sep, "/")
            f.write("\t".join((desc, "", ids[0], english_pair(store.ents, ids[0])[0], rel)) + "\n")
    print(f"{sum(map(len, seen.values()))} entities, {len(seen)} unique descriptions -> {args.out}")


def cmd_apply_descs(args):
    store = Store()
    table = {}
    for path in args.files:
        for line in read_text(path).splitlines():
            cols = line.split("\t")
            if len(cols) > 1 and cols[0].strip() and cols[1].strip():
                table[cols[0].strip()] = cols[1].strip()
    added = 0
    for eid, desc in list(missing_descs(store)):
        if desc in table:
            attr = ast.Attribute(ast.Identifier("desc"), text_pattern(table[desc]))
            store.ru["ent-" + eid].attributes.insert(0, attr)
            added += 1
    print(f"applied {added} descriptions from {len(table)} texts, wrote {store.write()} files")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("import-corvax")
    p.add_argument("path")
    p.set_defaults(fn=cmd_import_corvax)
    p = sub.add_parser("todo")
    p.add_argument("--out", default=os.path.join(ROOT, "Tools", "_MRI", "loc", "todo"))
    p.set_defaults(fn=cmd_todo)
    p = sub.add_parser("apply")
    p.add_argument("files", nargs="+")
    p.set_defaults(fn=cmd_apply)
    p = sub.add_parser("check")
    p.set_defaults(fn=cmd_check)
    p = sub.add_parser("stats")
    p.set_defaults(fn=cmd_stats)
    p = sub.add_parser("unique", help="unique plain-text English strings of untranslated keys -> TSV to fill in")
    p.add_argument("--keys", default=".", help="regex on message keys, e.g. ^marking-")
    p.add_argument("--out", default="unique.tsv")
    p.set_defaults(fn=cmd_unique)
    p = sub.add_parser("apply-tsv", help="English<TAB>Russian lines -> every untranslated key with that English text")
    p.add_argument("files", nargs="+")
    p.add_argument("--keys", default=".")
    p.set_defaults(fn=cmd_apply_tsv)
    p = sub.add_parser("descs", help="unique English descriptions of translated entities -> TSV to fill in")
    p.add_argument("--files", default=".", help="regex on prototype paths, e.g. _RMC14/Entities/Objects")
    p.add_argument("--out", default="descs.tsv")
    p.set_defaults(fn=cmd_descs)
    p = sub.add_parser("apply-descs", help="English<TAB>Russian lines -> .desc of every entity with that English text")
    p.add_argument("files", nargs="+")
    p.set_defaults(fn=cmd_apply_descs)
    args = ap.parse_args()
    sys.exit(args.fn(args) or 0)


if __name__ == "__main__":
    main()
