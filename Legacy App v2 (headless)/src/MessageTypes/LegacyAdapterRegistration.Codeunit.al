namespace Origo.Bifrost.Reference.Legacy;

using Origo.Bifrost;

/// <summary>
/// Every app built on Bifröst registers once with the App Registry, so Foundation lists it in the
/// setup wizard and its aggregated notifications. Legacy App has no setup page, so it passes 0.
/// The inherent Execute grant exists only for metadata registration.
/// </summary>
codeunit 90107 "Legacy Adapter Registration"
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
        // HttpRequired: searching Legacy App v2 (headless)/src, including Logic, finds no own HttpClient use.
        // Foundation licensing calls belong to Foundation and do not count for this app.
        AppRegistry.AddApp(Apps, AppInfo.Id(), CopyStr(AppInfo.Name(), 1, 250), 0, false);
    end;
}
