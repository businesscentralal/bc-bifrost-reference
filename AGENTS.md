# AGENTS.md

> **Story writers and checkers:** read [docs/big-picture.md](docs/big-picture.md) first: scope, neighbours, standing design rules with date and source, and what a story in this repository must always state. The cross-app rules are on the portfolio page in the private support repository.

Instructions for coding agents in this repository. Read [BUILDING.md](BUILDING.md) before writing AL; for an existing app also [ADAPTING.md](ADAPTING.md).

- **Start from `MyApp.Hello.Get`** (`Bifrost Boilerplate/src/MessageTypes/MyHelloGetImpl.Codeunit.al`). One enum value + one `Access = Internal` codeunit implementing `"Msg Interface ori"`, `"Msg Discovery ori"` and `"Msg Contract ori"`.
- **Contract first.** Fill the chapter procedures with `"Msg Contract Mgt ori"` helpers (`Parameter`, `ResponseField`, `TextErrorEntry`, `ErrorEntry`, `TargetEntry`, `RelatedEntry`, `WorkflowStep`, `Example`). Required: overview, envelope, response, errors, effect, examples. Return `false` from a chapter that doesn't apply. Chapter text is English; errors are verbatim from the Labels; `effect.preconditions` match what `IsEnabled` checks.
- **Discovery:** `GetKeywords` and `GetSelectionDescription` return Labels with `Comment = 'is-IS=…'`, never `Locked`. `GetDescription` is ≤ 250 characters and says "Read-only" (Outbound) or "Commits" (Inbound).
- **Headless:** no UI and no `Commit` in the execution path; validate everything before the first write; writes run in an isolated Process codeunit (`RunIsolated`); every failure is `status = Error` with a message that says what to do; no silent success.
- **Platform:** use Foundation 28.0.26.0 or later and read the real symbols, never guess a signature; register with `App Registry ori`; one action on Bifrost Setup; one `Help.<Capability>.Get` per capability; secrets only in `Secret Store ori`, with `RedactRequestData()`.
- **HTTP registration:** call `AddApp(Apps, AppId, AppName, SetupPageId, HttpRequired)` (Foundation floor 28.0.26.0). Set `HttpRequired` to true only for the app's own outbound `HttpClient` calls, not calls owned by Foundation licensing or another extension. Record the source search at the call. Boilerplate and Legacy v2 pass false; Reference passes true because `Ref Rates Client` sends HTTP. When false and HTTP is off, the wizard shows **Not needed** (is-IS **Ekki þörf**); the app does not block **Next**, and **Enable HTTP for all apps** skips it.
- **Tests** through `Dispatcher ori` only. Keep the selection-card and contract lints passing and raise `ExpectedTypes` when you add a type.
- **Every Label, Caption and ToolTip** carries its is-IS text in `Comment`. Keep `Access = Internal` on Impl codeunits and the existing procedure signatures.

Use only the public Foundation API and this repository. Product documentation: <https://docs.bifrost.origo.is>.

## Message type naming

Use exactly three nonempty dot-separated parts, `Domain.Entity.Action` (`Capability.Entity.Verb`): for example `MyApp.ItemSummary.Get` and `Reference.GLAccountOverview.Get`. Two parts, four or more parts, empty parts and whitespace in parts are invalid for product apps; test apps are exempt. Keep enum ordinals when renaming, and update callers, contract chapters, discovery labels, translations and documentation together. Before publication run `pwsh -NoProfile -File tools/Test-ReferenceMessageTypeNames.ps1`; it applies the unchanged Foundation #1037 guard to every product folder in `.AL-Go/settings.json`.
