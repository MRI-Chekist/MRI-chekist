using System.Globalization;
using Content.Client.CharacterInfo;
using Content.Server.Mind;
using Content.Server.Roles.Jobs;
using Content.Shared._MRI.Localizations;
using Content.Shared.Roles;
using Robust.Shared.Localization;
using Robust.Shared.Prototypes;

namespace Content.IntegrationTests.Tests._MRI;

public sealed class MRIJobHighlightsTest
{
    private static readonly ProtoId<JobPrototype> Job = "CMSquadLeader";

    /// <summary>
    /// Chat highlights are looked up by the English job title, so the client has to know the job itself
    /// and be able to get its English title while playing in another language.
    /// </summary>
    [Test]
    public async Task JobIsKnownInAnotherLanguage()
    {
        await using var pair = await PoolManager.GetServerClient(new PoolSettings { Connected = true, Dirty = true });
        var server = pair.Server;
        var client = pair.Client;
        var map = await pair.CreateTestMap();

        var loc = client.ResolveDependency<ILocalizationManager>();
        var info = client.System<CharacterInfoSystem>();
        ProtoId<JobPrototype>? received = null;

        await server.WaitPost(() =>
        {
            var minds = server.System<MindSystem>();
            var mob = server.EntMan.SpawnEntity("CMMobHuman", map.GridCoords);
            var mind = minds.CreateMind(pair.Player!.UserId, "Test");
            minds.TransferTo(mind, mob);
            server.System<JobSystem>().MindAddJob(mind, Job);
        });
        await pair.RunTicksSync(10);

        await client.WaitPost(() =>
        {
            info.OnCharacterUpdate += data => received = data.JobId;
            info.RequestCharacterInfo();
        });
        await pair.RunTicksSync(10);

        await client.WaitAssertion(() =>
        {
            Assert.That(received, Is.EqualTo(Job));

            var english = loc.DefaultCulture!;
            var russian = new CultureInfo("ru-RU");
            if (!loc.HasCulture(russian))
                loc.LoadCulture(russian);

            loc.DefaultCulture = russian;
            var job = client.ProtoMan.Index(Job);
            Assert.Multiple(() =>
            {
                Assert.That(job.LocalizedName, Is.Not.EqualTo("Squad Leader"));
                Assert.That(MRICulture.GetStringIn("en-US", job.Name, loc), Is.EqualTo("Squad Leader"));
                Assert.That(loc.DefaultCulture!.Name, Is.EqualTo("ru-RU"));
            });

            loc.DefaultCulture = english;
        });

        await pair.CleanReturnAsync();
    }
}
