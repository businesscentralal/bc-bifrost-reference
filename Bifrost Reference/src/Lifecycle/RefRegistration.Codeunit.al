namespace Origo.Bifrost.Reference;

using Origo.Bifrost;

/// <summary>
/// Registers this app with Bifröst Foundation's application registry.
///
/// This one subscriber is what makes the app visible to Foundation's shared administration:
/// the row in the Bifrost Setup Wizard's app list and its "enable HTTP" step, the aggregated
/// "HTTP client requests are not enabled for: …" notification on the Bifrost Setup page, and
/// the app's name on Bifrost App Secrets. A dependent app never shows a notification of its own
/// for HTTP or credentials; it registers here and Foundation aggregates.
///
/// Every Bifröst app has exactly one of these. The fourth argument is the app's own setup page;
/// the fifth says whether the app itself needs outbound HTTP.
/// The inherent Execute grant exists only for metadata registration.
/// </summary>
codeunit 90006 "Ref Registration"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"App Registry ori", OnRegisterApps, '', false, false)]
    local procedure RegisterApp(var Apps: Record "Registered App ori" temporary)
    var
        AppRegistry: Codeunit "App Registry ori";
        AppInfo: ModuleInfo;
    begin
        NavApp.GetCurrentModuleInfo(AppInfo);
        // HttpRequired: src/ExchangeRates/RefRatesClient.Codeunit.al, TrySend, owns Client.Send.
        // Foundation licensing calls belong to Foundation and do not determine this flag.
        AppRegistry.AddApp(Apps, AppInfo.Id(), CopyStr(AppInfo.Name(), 1, 250), Page::"Ref Setup", true);
    end;
}
