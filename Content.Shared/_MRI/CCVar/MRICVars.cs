using Robust.Shared.Configuration;

namespace Content.Shared._MRI.CCVar;

[CVarDefs]
public sealed class MRICVars
{
    /// <summary>
    /// Game language, a folder name from Resources/Locale (en-US, ru-RU...).
    /// Each side reads its own value: the client picks its UI language in the options menu,
    /// the server sets the language of everything it writes (chat, popups, announcements).
    /// Applied on start, so a change needs a restart.
    /// </summary>
    public static readonly CVarDef<string> Culture =
        CVarDef.Create("mri.culture", "en-US", CVar.ARCHIVE);
}
