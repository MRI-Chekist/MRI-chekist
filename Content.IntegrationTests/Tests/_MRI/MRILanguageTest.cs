using Content.Client.Options.UI.Tabs;
using Content.Shared._MRI.Localizations;
using Robust.Shared.ContentPack;
using Robust.Shared.Localization;
using Robust.Shared.Log;

namespace Content.IntegrationTests.Tests._MRI;

public sealed class MRILanguageTest
{
    [Test]
    public async Task PickFallsBackToEnglish()
    {
        await using var pair = await PoolManager.GetServerClient();
        var server = pair.Server;
        var loc = server.ResolveDependency<ILocalizationManager>();
        var log = server.ResolveDependency<ILogManager>().GetSawmill("test");

        Assert.Multiple(() =>
        {
            Assert.That(MRICulture.Pick("ru-RU", "en-US", loc, log).Name, Is.EqualTo("ru-RU"));
            Assert.That(MRICulture.Pick("de-DE", "en-US", loc, log).Name, Is.EqualTo("en-US"));
            Assert.That(MRICulture.Pick("not a culture", "en-US", loc, log).Name, Is.EqualTo("en-US"));
            Assert.That(MRICulture.Pick("", "en-US", loc, log).Name, Is.EqualTo("en-US"));
        });

        await pair.CleanReturnAsync();
    }

    [Test]
    public async Task OptionsTabBuilds()
    {
        await using var pair = await PoolManager.GetServerClient();
        var client = pair.Client;
        var loc = client.ResolveDependency<ILocalizationManager>();
        var res = client.ResolveDependency<IResourceManager>();

        await client.WaitPost(() =>
        {
            var languages = MRICulture.ListLanguages(loc, res, "en-US");
            Assert.That(languages, Is.Not.Empty);
            Assert.That(languages[0].Name, Is.EqualTo("en-US"));

            Assert.DoesNotThrow(() => _ = new MiscTab());
            Assert.That(loc.GetString("mri-ui-language"), Is.Not.EqualTo("mri-ui-language"));
        });

        await pair.CleanReturnAsync();
    }
}
