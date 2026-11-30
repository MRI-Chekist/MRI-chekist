using System.Globalization;
using Robust.Shared.ContentPack;
using Robust.Shared.Utility;

namespace Content.Shared._MRI.Localizations;

public static class MRICulture
{
    /// <summary>
    /// Locale folders with fewer .ftl files are treated as stubs and not offered in the options menu.
    /// </summary>
    public const int MinFilesToList = 10;

    /// <summary>
    /// Returns the wanted culture if its folder exists in Resources/Locale, otherwise the fallback one.
    /// </summary>
    public static CultureInfo Pick(string wanted, string fallback, ILocalizationManager loc, ISawmill log)
    {
        if (!string.IsNullOrWhiteSpace(wanted) && wanted != fallback)
        {
            try
            {
                var culture = new CultureInfo(wanted);
                foreach (var found in loc.GetFoundCultures())
                {
                    if (found.Name == culture.Name)
                        return culture;
                }

                log.Warning($"No Resources/Locale/{wanted} folder, using {fallback}");
            }
            catch (ArgumentException)
            {
                log.Warning($"Unknown culture {wanted}, using {fallback}");
            }
        }

        return new CultureInfo(fallback);
    }

    /// <summary>
    /// Languages for the options menu: the fallback first, then every locale folder that is not a stub.
    /// </summary>
    public static List<(string Name, string Label)> ListLanguages(ILocalizationManager loc, IResourceManager res, string fallback)
    {
        var result = new List<(string Name, string Label)>();
        foreach (var culture in loc.GetFoundCultures())
        {
            if (culture.Name == fallback)
                continue;

            var files = 0;
            foreach (var path in res.ContentFindFiles(new ResPath($"/Locale/{culture.Name}/")))
            {
                if (path.Extension == "ftl")
                    files++;
            }

            if (files >= MinFilesToList)
                result.Add((culture.Name, Label(culture)));
        }

        result.Sort((a, b) => string.Compare(a.Label, b.Label, StringComparison.CurrentCultureIgnoreCase));
        result.Insert(0, (fallback, Label(new CultureInfo(fallback))));
        return result;
    }

    /// <summary>
    /// Returns a message in the given culture no matter what the current language is.
    /// Uses the current language if that culture is not loaded.
    /// </summary>
    public static string GetStringIn(string culture, string messageId, ILocalizationManager loc)
    {
        var current = loc.DefaultCulture;
        var wanted = new CultureInfo(culture);
        if (current == null || current.Name == wanted.Name || !loc.HasCulture(wanted))
            return loc.GetString(messageId);

        loc.DefaultCulture = wanted;
        try
        {
            return loc.GetString(messageId);
        }
        finally
        {
            loc.DefaultCulture = current;
        }
    }

    private static string Label(CultureInfo culture)
    {
        var name = culture.NativeName;
        if (name.Length == 0)
            return culture.Name;

        var first = name.Substring(0, 1).ToUpperInvariant();
        return first + name.Substring(1);
    }
}
