# Compatibility and evidence

## Supported scope

- Target: official DSH Desktop 0.3.0-rc.2; community plugin and local macOS helper.
- Node: 22+. DSH itself supplies its Host/client services.
- Native deployment target: macOS 13+. Build is for the local architecture; this is not a certified universal binary.
- Host native transport is private same-user files; navigation/settings use existing authenticated Connection Fetch routes.
- Default state namespace and helper bundle identity retain historical compatibility; they are not an additional model bridge or a secret.

## Current Desktop verification

On Desktop `0.3.0-rc.2` with Cordis `4.2.0`, all 141 Node checks passed against the exact `0.3.0-rc.2` session, session-data, session-store, session-projection, session-query and format-catalog packages. The SDK regression exercises the new cold-read path: `foldSurface` is absent from `@deepseek-ai/dsh-session` and is loaded from `@deepseek-ai/dsh-session-store`, while the old export remains the preferred path on older hosts.

After a real Desktop restart, the plugin appeared enabled on the Plugins page, the installed helper matched plugin version `0.5.0` and reported authorized notification permission, and the Host published a ready `session-menu.json` snapshot with five current nodes. Notification delivery/clicks and live approval/question interactions were not exercised on this Desktop version; these checks do not establish their end-to-end acceptance.

Development dependencies pin Cordis `4.2.0` and the directly tested DSH packages to `0.3.0-rc.2`. The runtime gate declares `engines.dsh: >=0.2.0-rc.2 <0.4.0-0`; session and format-catalog peers use the same range, and `dsh-session-store` is an optional peer for hosts that provide the moved surface folder. No native helper change is required for this compatibility update.

## Evidence levels

| Evidence | What it establishes | What it does not establish |
|---|---|---|
| Node tests with pinned Cordis | Request lifecycle, first-wins, event aggregation, settings validation and routing contracts | Actual notification delivery or exact Desktop UI rendering |
| Tests with installed Desktop Cordis artifact | Plugin API registration/disposal on that exact runtime | All future DSH releases |
| Real AppKit native regression | Question layout, scrolling, original choice labels, command/context display and matching navigation ack behavior | Notification-center actions by themselves |
| Local source build and signature check | Current architecture can compile with CLT; bundle integrity verifies | Gatekeeper acceptance of downloaded prebuilt apps or Intel/older OS device verification |
| Safe live notification click | Real callback and exact Desktop session ack on the test machine | Execution of real commands or new model messages |

Prior implementation was verified on official Desktop 0.2.0-rc.2, macOS 27.0.1 / Apple Silicon. For v0.2.0, the official package installer loaded the source tarball in a fresh isolated profile. The production Desktop loaded the renamed plugin, rendered the settings section, persisted a toggle through authenticated RPC, and reported matching plugin/helper versions plus authorized notification permission. The helper consumed and posted the safe test queue entry; the corresponding notification-click acceptance check is recorded separately. No blanket support is claimed for older Desktop versions.

For Desktop 0.2.1-rc.1, whose plugin compatibility gate rejects exact-version pins that no longer match the runtime, the session/format-catalog peers were widened to `>=0.2.0-rc.2 <0.3.0-0`. Verified here: the plugin's Node regressions pass against the installed 0.2.1-rc.1 session, session-query and format-catalog packages (113/113); `foldSurface` and `deriveEventMessage` are byte-identical to 0.2.0-rc.2; the format catalog is unchanged apart from additions and `SESSION_FORMAT_VERSION` remains 4; and the live Desktop resumed writing the session-menu snapshot after the range change. Real notification delivery, menu interaction and approval/question windows on 0.2.1-rc.1 remain separate live acceptance steps, as they were for 0.2.0-rc.2.

## Operational limits

The current helper coordinates one local active DSH profile/state namespace. Multiple simultaneous Hosts sharing it require separate state directories/helpers and are not certified here. The official Desktop Host starts the helper through LaunchServices; CLI profiles do not start it automatically. The helper follows the Desktop bundle's running processes, so minimizing/closing a window does not stop it, but quitting Desktop does. Installation retires the old managed login LaunchAgent and keeps a backup. Aggregation can only track descendant runs observed while the plugin is loaded. Foreground leases expire after five seconds and retain sequence history for at most 128 client views; delayed packets from an evicted identity are outside that retained history. Result-unknown submissions never auto-retry. Notification previews and action availability depend on macOS settings and available banner space; default approval click always opens details.

The session menu publishes one complete `session-menu.json` snapshot per revision into the private state directory: at most 4 MiB for the whole envelope and 2,000 nodes, directory `0700` and file `0600`, display changes coalesced to at most once per second with a two-second heartbeat, cold history discovery no more often than every 30 seconds with at most four concurrent read-only observations, and a snapshot older than six seconds presented as stale. Titles are clipped so the displayed `workspace · session` line stays within 200 Unicode characters and previews to 240 on one line. A budget overrun drops the lowest-priority complete branches and reports how many nodes were omitted instead of truncating silently; the five recent root sessions, the exclusion of subagents and blank/archived sessions, and the activity area's priority order are fixed rules, not tuning constants.

## v0.2.0 distribution checks

- Public GitHub installation `github:realDGD/dsh-macos-notify#v0.2.0` succeeded through the official package manager in a second isolated profile; no model or command was run.
- Downloaded the published release tarball and SHA256SUMS; its checksum matched. Archive ownership headers are normalized, and local state, session identifiers, machine paths and official binary/icon assets are excluded.
- [Release-tag CI](https://github.com/realDGD/dsh-macos-notify/actions/runs/37544661825) passed Node 22, Node 24 and the hosted macOS native regression/build/signature jobs. These hosted checks do not certify actual notification behavior on every OS/architecture.
- At the v0.2.0 release checkpoint, the renamed helper posted the safe notification and its new user-click check was pending. Later native callback/session-selection evidence is separate from that historical release checkpoint; it does not imply current menu acceptance.

## v0.3.0 rendering checks

- Node renderer regressions verify table/list/code rendering, four math delimiters, exact TeX in blockquotes/nested lists, inert HTML, blocked image loading, invalid-formula fallback and all vendored file/font hashes and notices.
- Real native AppKit checks cover parameter formatting/original view/copy, large numbers/escapes/duplicate keys/leading combining characters, narrow-window command/parameter wrapping and existing question/navigation regressions.
- Actual WebKit in the native question disclosure loads local fonts, renders tables and formulas, wraps long table cells, keeps a bounded scrollable context pane and blocks programmatic external navigation. The context renderer loads only when expanded.
- The regression runs inside an application bundle with spaces in its path, matching installed resource-URL behavior. Navigation compares normalized local URLs while rejecting other documents, query/fragment variants and programmatic external navigation.
- This is component/layout evidence. Live visible-window and notification-click acceptance remain separate checks; older macOS/Intel real-device validation is still required.

## v0.3.1 reminder and diagnostic checks

- Regression tests cover concurrent client leases, out-of-order and expired presence, disposal, stale child generations, queue failure and exact test/session/request/timestamp-bound confirmation.
- The native safe-test payload retains its identity through the notification callback. Delivery receipts contain only a validated test ID, coarse acceptance state and timestamp, use private permissions and retain at most 32 records.
- A macOS accepted receipt means the system accepted the notification request. Actual display depends on system settings. Only a matching authenticated Desktop selection acknowledgement reports a confirmed test jump.
- Live Desktop reload and notification-click acceptance remain separate from these source/component checks.

## v0.4.0 session-menu checks

- Node regressions cover official names/Pins, normal forks versus subagents, current-turn and inherited-message boundaries, actual todos, waiting-state ownership, bounded graph snapshots, cold-read cancellation/disposal and stale-result rejection.
- Real native component tests cover 400 expanded children, deep/narrow trees, Unicode titles, one-line previews, scroll bounds, keyboard/accessibility, loading/stale recovery and menu-only disable/re-enable. A real independent question window retains its draft during menu navigation/close.
- Native action fixtures cover the context menu, the Notify settings gear, confirmation for live or uncertain task state, and outside-click dismissal without consuming the original click. Node tests cover the typed settings destination and acknowledgement. The installed 0.2.1-rc.2 frontend registry's slot-store shape is verified in isolation; physical context-menu clicks and live Desktop settings navigation remain separate acceptance checks. The client-interface dependency is recorded in [the status-action decision](../.agents/notes/implemented/feature/2026-10-18-status-menu-actions.md).
- Cold child navigation uses the official SubagentAddress derived from a fresh private Host snapshot. Unknown/stale lineage produces a visible failure instead of guessing a workspace. No browser fallback is used by menu clicks.
- These checks establish source/component contracts. Current Desktop reload, visible menu interaction and real notification/session-selection acknowledgement remain separate live acceptance steps. macOS 13/Intel device acceptance is still unverified.

The menu uses the runtime-provided session and format-catalog peer packages to fold the same retained observation; on DSH 0.3 the surface folder comes from the runtime-provided `dsh-session-store` package through the compatibility fallback. `sessionPersistence.stat` supplies lightweight revision tokens. Cache identity includes the persistence instance and session revision. Unchanged histories do not exceed the SDK’s prepared-cache capacity with repeated full reads, and no second uncancellable surface read is held across disposal. Development/manual source installs use `npm ci --ignore-scripts`; DSH package installs resolve the declared peer packages and run approved lifecycle scripts.

## v0.5.0 stable release

Build 26 verification: Node regressions, full native tests, a source build targeting macOS 13, signature checks and exact-revision CI passed for the implementation. On the local test machine, the expanded context component displayed dark Markdown tables/formulas/code correctly, and the approval context disclosure remained visible at the default window size and reachable in a smaller window. The user also confirmed the system notification's official icon. These are specific checks, not certification across every supported OS.

The user confirmed production menu expansion/collapse and correct recent-session navigation. After Build 31 deployment, the user also confirmed choices/text survive closing and reopening a question window, Clear answers resets all fields without canceling the request, and answering/canceling in DSH removes the old menu action. Native regressions cover three independent questions, notification reentry during disconnection, accepted/stale results and unknown-result timeout followed by authoritative withdrawal. Drafts are memory-only; quitting the helper discards them. These local checks do not certify every OS or device. See [release procedure](release.md).

### Activity semantics

Activity is connection-local. Existing running/waiting sessions are captured at connection; official live turn/start events capture even runs ending between refresh ticks. Historical errors and idle pins are not activity. Pin order applies within tracked activity. Recent history keeps five roots after excluding tracked activity; child sessions never occupy a root-history slot. Read/filter controls are removed, and legacy private read marks are retained but ignored. Cancellation causes remain separate from actual interrupted/error/max-tokens results, including unknown legacy causes. The one-local-Host boundary and existing size/refresh bounds still apply.


The fish icon tracks the current concurrent run batch before snapshot writes are coalesced. Waiting approval/question turns remain unfinished; a new turn after the batch ends does not inherit its old terminal colors. Opening the panel acknowledges the current icon alert without changing a turn or official answer. User cancellations create no alert. Retina raster tests assert 44×44 pixels for a 22-point symbol at scale 2. Display-paced sizing uses the macOS 14+ display link and a macOS 13 screen-rate timer; compilation targets macOS 13, but real macOS 13 device acceptance remains unverified.


### Language support

DSH Notify follows the official DSH client locale service; it has no independent language setting. Stable v0.5.0 supports English and Chinese. Version 0.5.1 extends settings, menus, new notifications, native approvals/questions and context helpers to all eight languages listed in [localization](localization.md); this requires a matching rebuilt helper. Original titles, questions, options, commands, parameters and answers remain literal. Open native input controls, selections and drafts are retained during language changes. Delivered notifications keep their sending language through locale-specific action categories. Unsupported languages fall back to English.

Current-source regressions cover complete catalogs and placeholders, authenticated language validation, regional tags, stale updates, reconnect/retry/coalescing/disposal, settings rendering, literal parameters, synthetic-name provenance, open-window draft identity, narrow native status/footer layout and menu approval widths in all eight languages. Actual offline WebKit tests switch through all eight languages while retaining Markdown content and scroll position. Real Desktop language-switch acceptance, notification delivery/clicks and native-speaker review of the added translations remain separate checks; no live helper replacement is part of these tests.

### Automatic native installation (v0.5.0, Build 31)

A package `postinstall` compiles the helper locally and installs it only after DSH/pnpm permits that package's build scripts. It verifies the staging signature before replacement, reuses matching verified bundles, protects open panels and hidden unsent drafts, retains settings and previous Apps, and prevents concurrent replacements. It deliberately defers LaunchServices registration and helper startup to Desktop. `--profile web` can install/compile the package but does not install it in the Desktop profile or add standalone-Web lifecycle support. Installing through the Desktop-supplied CLI uses `--profile desktop`.

The macOS 13 SDK build excludes all `CADisplayLink` / `NSView.displayLink` references at compilation and uses a screen-rate timer. A newer SDK enables those interfaces with a macOS 14 runtime check. Both paths target macOS 13; building with a newer SDK while disabling the new interfaces is not an actual old-SDK or macOS 13 device test. Local ad-hoc signing does not bypass package-manager approval, macOS notification permission or Gatekeeper policies.

Stable v0.5.0 adds automatic installation; Preview 1 still needs a matching manual helper build. The official CLI/pnpm lifecycle was exercised in a fresh isolated profile: scripts were blocked before approval, then the exact approved Git package built and installed the signed helper. A scoped rebuild reused the helper with an open-draft lease without replacing it. These checks do not establish standalone-Web runtime support or actual macOS 13/Intel device acceptance.
