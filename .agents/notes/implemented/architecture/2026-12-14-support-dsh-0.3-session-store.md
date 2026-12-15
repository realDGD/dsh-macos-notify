# Agent Note: Support DSH 0.3 by resolving the moved Session surface folder

Status: implemented

## Problem

DSH Desktop `0.3.0-rc.2` breaks this bundle in two independent ways. The compatibility gate rejects the declared `>=0.2.0-rc.2 <0.3.0-0` session peers, so the bundle is skipped before its code runs. If only the gate is widened, module loading still fails because `foldSurface` is no longer exported from `@deepseek-ai/dsh-session`; the official 0.2.3 migration moved it to `@deepseek-ai/dsh-session-store`.

The plugin must keep loading on the existing 0.2.x line while using the new package on 0.3.x. A static import from either package alone cannot express both contracts.

## Decision

`package.json` declares `engines.dsh: >=0.2.0-rc.2 <0.4.0-0`. The host gate therefore admits the verified 0.2/0.3 corridor without pretending that every 0.3 prerelease has the same package layout. Session and format-catalog peers use the same host range, and `@deepseek-ai/dsh-session-store` is an optional peer bounded to its published `>=0.2.3-alpha.4 <0.4.0-0` line.

`lib/menu-source.js` imports the session package as a namespace and uses `sessionPackage.foldSurface` when that export exists. Otherwise it lazily imports `foldSurface` from `@deepseek-ai/dsh-session-store` and caches that promise. `deriveEventMessage` remains on `@deepseek-ai/dsh-session`, and the format catalog import is unchanged. The fallback runs only for cold history discovery, so live Session reads do not depend on the new package.

Development and SDK test dependencies pin the exact `0.3.0-rc.2` packages with Cordis `4.2.0`. The SDK fixture mounts the real Memory SessionData provider, SessionStore, SessionProjectionRegistry and SessionQueryEngine; its cold-read regression therefore executes the new fallback rather than a hand-written surface fold.

This supersedes the peer-only decision in [the 0.2.x widening note](2026-10-17-widen-session-peer-range.md).

Live todo reads use `getProjections(session, ["todos"])` when available. Only hosts without that method use the deprecated `snapshot` method. An exception from the current provider propagates through the existing menu failure path. Retrying through the deprecated alias could invoke the same failing method twice.

The asynchronous module load introduces a second cancellation point after the query returns. The worker checks its lifetime and abort signal again before folding and caching, and releases the observation in `finally`. A cancelled read must leave the next discovery free to read the same revision again.

## Alternatives considered

**Pin the plugin to Desktop `0.3.0-rc.2` and import only from `dsh-session-store`.** This is the smallest diff, but it removes the working 0.2.x installation and makes every future host upgrade a source change. The namespace import plus lazy fallback keeps one source artifact across the move.

**Keep the peer-only gate and widen it to `<0.4.0-0`.** The gate would admit 0.3, but it would still say nothing about the new direct package dependency. Adding a required `dsh-session-store` peer would make 0.2 hosts fail the gate because that package did not exist there; `engines.dsh` plus an optional peer expresses the actual host contract.

**Use an exact-version profile exemption.** An exemption is local to one profile and one exact plugin/host pair. It would not repair the missing export for other installations and would not travel with the repository.

**Vendor or copy `foldSurface` into the plugin.** The function is an official Session-format interpreter whose behavior must stay aligned with the host catalog. A private copy would duplicate format logic and drift silently.

## Consequences

- The same link-installed source loads on 0.2.x and 0.3.x; 0.3 cold history uses the official `dsh-session-store` implementation.
- The compatibility gate is now a host-range statement rather than a per-package statement. A future incompatible change inside the admitted 0.3 line will be caught by the exact-version SDK regressions and live Desktop verification, not by the gate alone.
- The optional session-store peer is intentional: old hosts do not provide it, while new hosts resolve it from the installation before profile dependencies.
- No Swift source, helper bundle identity, notification permission or native installer behavior changed.

## Testing

- `npm test`: 141/141 passed against the exact `0.3.0-rc.2` development packages.
- `npm run check:release`: passed; package contents and both lockfiles agree.
- Real Desktop `0.3.0-rc.2` restart: the plugin is listed and enabled, helper `0.5.0` is running with authorized notification permission, and `session-menu.json` changed to a new generation with `availability: "ready"` and five current nodes.
- The fast-adapt `quick-smoke` mock does not provide `connection.fetch`, so it cannot execute this Host plugin's route registration. The repository's real Cordis route-registration regression passes; this is a mock-coverage limit, not a runtime failure.
- The original 0.2.2-rc.1 SDK fixture passed all three cold-history checks against the updated source in an isolated dependency tree. Menu tests cover legacy and current projections, provider errors and cancellation across the asynchronous loader.
- Live notification clicks and approval/question window interactions remain separate acceptance steps.
