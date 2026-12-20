# Project memory

## Product intent & audience

- Single-page canvas sandbox app: posed character on a toilet, scatological mess simulation, synthesized sound engine — user wants it "more realistic and a tad more filthy."
- Audience is niche adult-humor/novelty; goal is grounded realism over cartoon styling.

## Brand personality & voice

- Playful but grounded; leans crude by design, with craftsmanship in the detail (gradual grime, effortful physics, contextual audio).

## Visual design & UX direction

- Shaded, lifelike rendering: warm skin with strain flush, sweat sheen; fabric with wrinkles, stretch, seams that strain; no cartoon outlines/flat fills.
- Filth system: gradual smudges that creep, darken, dry with crusty edges; smear residue on skin/fabric contact areas; floor puddles that bead, merge, splash, leave dried rings; haze/cling and fly activity tied to elapsed time.
- Physics/motion: effortful extrusion (slow starts, pauses, varying thickness), splatter on impact, water displacement in bowl, post-release aftermath (trembling, exhale, progressively cleaner wiping streaks).
- New "Blast" mode: dedicated button + slider; liquid shoots out violently under pressure — wide splatter arc, droplets, streaks, ricochet puffs; screen shake, haze, stink spike then decay; works bare and clothed (clothed soaks/stains fabric, sagging).
- Audio: fully synthesized; fart bursts rebuilt with attack build-up, rippling random warble, sputter, tapered tail, sub-bass thump on screen-shake, crisp "rip" layer; extrusion has sticky-slip friction synced to visual pauses, gloopier bassy sludge/liquid, dry snaps for cracking pieces; blast has pressure release + spray hiss + wet splats; muffling through fabric, bowl echo, ambience (drips, skin friction, fabric creak).
- UI: grouped control dock with sliders, worded consistency labels (Rock Hard / Poop / Sludge / Liquid), master "Realism" toggle; mobile touch gestures supported.

## Decisions, constraints & rationale

- Priorities agreed: sound engine first, then blast mode, then visuals/persistence.
- Gradual grime will be always-on default (fits "more filthy"); user can request a toggle later.
- Blast is on-demand (button + slider), not just a high-slider effect.
- Supabase persistence: save settings/favorites to DB with local fallback if unavailable; auth handled via existing secure storage — never store credentials/tokens in memory.
- Audio engine is fully synthesized (no samples) — all new sounds must fit that constraint.

## Open questions & assumptions

- User hasn't weighed in on gradual-grime toggle vs. default — proceeding with default.
- Assumption: character/scene composition stays as-is; rework is styling/behavior, not structural.
- Verify during build that Supabase persistence works; report any failures.