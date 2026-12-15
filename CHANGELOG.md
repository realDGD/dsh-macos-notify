# Changelog

## 0.5.1 — 2026-12-15

- Prefer the current session projection API with support for older hosts. Discard cancelled history reads before folding or caching them.
- Add a Homebrew source formula for DSH Desktop.

### Languages

- Follow all eight DSH languages across settings, notifications and their actions, the menu bar, native approval/question windows and Markdown context helpers. Add Japanese, Spanish, French, German, Russian and Portuguese catalogs and READMEs using the English example images. Reuse official DeepSeek approval, session, question and subagent terminology; keep original content and drafts unchanged during language switches.
- Size menu approval buttons to their translated labels, retaining the compact action menu when space is limited.

### Helper lifecycle

- Launch the menu-bar helper immediately when a fast Desktop restart leaves the previous helper's `helper-status.json` looking fresh although that process has already exited: the activation check now also probes the recorded pid, and recovery probes run at 1s, 2.5s and 5s before the 10s watchdog. Reopening DSH no longer leaves the menu bar and notification helper absent for up to ten seconds; the live Host logs showed the helper arriving 12s after launch on a quick restart and 2s when the previous helper had already exited.
- Hand a notification click back to Desktop even when Desktop is closed. macOS may launch this helper only to deliver the click; the helper previously returned from the Desktop lifecycle gate before wiring the notification delegate, so that launch response was dropped. The delegate and interaction wiring now come first, a click without Desktop writes the pending session request, opens Desktop and exits once the hand-off is on its way (Desktop then boots its own helper), and interaction clicks that arrive without Desktop are logged instead of opening a stale window. Validated with an isolated `--simulate-no-desktop --simulate-click` run: request written, Desktop opened, helper exited in ~2.5s.

### Compatibility

- Support DSH Desktop `0.3.0-rc.2`. `foldSurface` moved from `@deepseek-ai/dsh-session` to `@deepseek-ai/dsh-session-store`; the menu source now uses the old export when available and dynamically falls back to the new package, preserving 0.2.x compatibility. The host gate now declares `engines.dsh: >=0.2.0-rc.2 <0.4.0-0`, with session/format-catalog peers widened to the same range and an optional session-store peer. Development and SDK regressions run against the exact `0.3.0-rc.2` packages.
- Widen the `@deepseek-ai/dsh-session` and `@deepseek-ai/dsh-session-format-catalog` peers from the exact `0.2.0-rc.2` pin to `>=0.2.0-rc.2 <0.3.0-0`, so the DSH 0.2.1-rc.1 plugin compatibility gate keeps loading the bundle (the old pin made the Host skip it entirely) while still blocking `0.3.0` prereleases. Verified with the plugin's Node regressions against the installed 0.2.1-rc.1 runtime packages (113/113) and by the live Desktop resuming the session-menu snapshot.

### Distribution

- Accept GitHub's own `noreply@github.com` committer identity in the history audit. Web-interface edits, suggestion commits and pull-request merge refs no longer fail the privacy gate, while personal commit addresses are still rejected.

## 0.5.0 — 2026-10-09

### Draft lifecycle

- Keep independent question text and selections when closing/reopening a form or briefly disconnecting, including notification reentry. Clear obsolete drafts on confirmed request withdrawal or native acceptance.
- Add Clear answers to the question footer; reset all choices/text without submitting or canceling the request. Disable it while submitting or after settlement.
- Protect hidden unsent drafts from installer replacement without holding the official timed-question wait after closing a window. Drafts remain memory-only and are discarded when the helper quits.

### Installation and language

- Add Chinese and English READMEs with user-selected native screenshots and recordings, a Desktop-first installation walkthrough, an agent-assisted fallback and troubleshooting.
- Keep private work plans, local distributions and signing materials out of Git; retain normalized release metadata and history auditing.

- Compile and install the native helper from an approved plugin package lifecycle script. Reuse matching verified Apps, protect open drafts, back up upgrades, retain settings, serialize application replacement and defer startup to Desktop. Keep manual installation and an explicit native-install opt-out.
- Build for macOS 13 with SDK-aware animation selection: omit macOS 14 display-link interfaces on SDK 13 and retain the screen-rate timer fallback.

- Follow DSH's English/Chinese language live across settings, menu, notifications, approval/question windows and context helpers. Preserve original content, selections and open drafts; delivered notification actions retain their sending language.

### Notifications and session menu

- Produce a plugin installation package and a separate complete source archive with exact-commit manifest and SHA-256 checksums. Normalize archive ownership/timestamps and audit all reachable Git history plus the actual archive contents before distribution.
- Document independent source installation, safe upgrades/uninstall and the distinction between automated coverage, local live acceptance and untested OS/device combinations.

- Size short approval command/argument previews to their text and group related controls more tightly, keeping the context disclosure visible at the default window height. Long previews and narrow windows remain scrollable.
- Normalize bundled context-document URLs before navigation checks so expanded question/approval Markdown loads from the installed app instead of leaving a blank pane. Run the WebKit regression from a real application bundle.
- Reserve approval-control space in both text constraints and immediate row layout, including older macOS control metrics.
- Add the white fish.circle menu symbol with an independently colored ring, rotating fish and one-second pause. Track concurrent run batches before snapshot coalescing; acknowledge alerts on panel opening and ignore user cancellations.
- Stack green Allow once and red Deny buttons vertically. Keep approval context in the notification's details entry and remove the redundant menu-row details button.
- Pace the 0.26-second expansion with the display refresh rate and preserve transitions across unchanged Host heartbeats.

- Follow DSH Desktop startup and exit instead of login startup. Retire and back up the old managed LaunchAgent; the Desktop plugin recovers a missing helper without creating duplicates or affecting CLI profiles.
- Resize the popover before its content view so AppKit cannot restore the old outer size and clip expanded rows.
- Animate section height with a short synchronized transition instead of the whole popover effect. Respect Reduce Motion, retain unchanged rows and sticky roots, and replace interrupted transitions from their current size.
- Share four compact rows between activity and recent history: split evenly when both overflow and lend unused slots to the longer section. Show each section's disclosure only when more rows remain.
- Avoid rebuilding session rows while the menu is closed or a request submenu is tracking. Multiple approvals include the command and numbered request labels.

- Add per-session menu-bar Allow once, Deny and complete question-form actions. Multiple requests use explicitly bound entries; stale, submitting and already accepted requests cannot be submitted again.
- Scope activity to runs observed or started during the current Host connection; retain their terminal results without importing old errors or dormant pins.
- Distinguish official user/parent/hook/environment cancellation causes from failures, crash recovery and unknown legacy stops. Use 未分组 for sessions outside registered workspaces.
- Show all connection-local activity without read acknowledgments or filters; ignore old private read marks.
- Separate activity and recent-history viewports, put connection status alongside the heading, keep expanded roots reachable and enlarge disclosure controls.
- Remove unused disclosure spacing from root conversations without subagents while preserving nested tree alignment.
- Use fixed viewports with expand/collapse arrows, complete-row heights and explicit up/down controls for screen-bounded trees. Disable wheel scrolling and omit controls for fitting/empty sections.
- Center status dots in their left gutter and across the full row; omit the redundant navigation hint and its reserved space.
- Put completed/total inside todo rings and use a green check when all todos finish. Preserve notification navigation, questions and approval behavior.

## 0.4.1

- Blend the session table and scrolling viewport into the native popover material instead of showing a separate opaque dark rectangle.

## 0.4.0

- Add an optional native menu-bar popover for active conversations, expandable nested subagents and five recent root conversations.
- Use official workspace/session names and Pin order; prioritize pending input/approval, failures and runs. Preserve ancestor state when an active descendant promotes its branch.
- Show one-line human input/current-turn formal answer, accessible state labels/colors and completed/total rings from actual todos. Ordinary user forks remain roots.
- Reuse authenticated, acknowledged Desktop navigation, including official child-session addresses; closing the popover preserves independent question drafts.
- Add a validated enable/disable setting, private bounded snapshots, loading/unavailable/stale indicators and lifecycle-owned discovery/refresh.
- Include all Host/native sources in the source distribution; retain existing notification behavior, app identity and local icon handling.

## 0.3.1

- Keep foreground quiet state per client window, expire inactive leases and ignore out-of-order presence packets. Focus changes and disposal release only that window’s lease.
- Ignore stale child-turn ends, starts and errors so older events cannot flush or cancel a newer task summary.
- Show safe test progress from queueing through macOS acceptance and actual matching Desktop session confirmation. Queue failure, rejection and timeout no longer imply success; old or unrelated receipts cannot confirm a new test.
- Report plugin/helper version mismatch explicitly and keep diagnostic status limited to validated versions, coarse states and timestamps. Private receipt history is bounded.

## 0.3.0

- Approval arguments default to indented JSON, with exact original view and copy controls. Formatting preserves key order, numbers and string escapes.
- Long commands and parameters soft-wrap at the current window width without horizontal scrollbars.
- Expanded question/approval context renders Markdown tables, lists, quotes, code and LaTeX formulas using bundled offline components. Long content remains scrollable and table cells wrap.
- Context is loaded only when expanded; rendering failure retains original text. The context view has no approval/answer capability and does not fetch remote images or execute supplied HTML.

## 0.2.0

- Rename the plugin/repository to `dsh-macos-notify` and the helper to **DSH Notify.app**.
- Produce completion/error reminders directly from official DSH events, without the old browser relay.
- Add per-kind notification settings, sound, child-task scope/aggregation, foreground quiet mode, version/permission diagnostics and a safe test button.
- Preserve interactive Allow/Deny, full approval context/commands, multi-question options plus individual text input, Markdown/highlighting, verified Desktop navigation and first-wins handling.
- Ship helper source, Command Line Tools build/install/upgrade/uninstall scripts, backup protection, MIT license, package/privacy checks and Node/native CI.

Current scope: DSH Desktop 0.2.1-rc.1, one active local Host/state namespace. Native source builds target macOS 13+ on the build machine's architecture; older OS and Intel device acceptance need separate validation. No downloaded prebuilt helper or official icon asset is distributed.
