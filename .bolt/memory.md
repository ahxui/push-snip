# Project memory

## Product intent & audience

- Single-page canvas sandbox app: posed character on a toilet, scatological mess simulation, synthesized sound engine — user wants it "more realistic and a tad more filthy."
- Audience is niche adult-humor/novelty; the goal is grounded realism over cartoon styling.

## Brand personality & voice

- Playful but grounded; leans crude by design, with craftsmanship in the detail (gradual grime, effortful physics, contextual audio).

## Visual design & UX direction

- Moving away from cartoon outlines/flat fills toward shaded, lifelike rendering: warm skin with strain flush, sweat sheen, skin compression under clothing; fabric with wrinkles, stretch marks, seams that strain.
- Filth system: gradual smudges that creep, darken, and dry with crusty edges; smear residue along skin/fabric contact areas; floor puddles that bead, merge, splash, and leave dried rings; haze/cling and fly activity tied to elapsed time.
- Physics/motion: effortful extrusion (slow starts, pauses, varying thickness), splatter/deformation on impact, water displacement in bowl, post-release aftermath (trembling, exhale, progressively cleaner wiping streaks).
- Audio: driven by on-screen consistency (pitch/wetness), muffling through fabric, bowl echo, plus ambient contextual sounds (skin friction, fabric creak, drips).
- UI: control dock with grouped sliders, worded consistency labels (Rock Hard / Poop / Sludge / Liquid), master "realism" toggle; mobile touch gestures supported.

## Decisions, constraints & rationale

- Supabase is already connected to the project; proposed persisting favorites/settings there (auth requirements handled via existing secure storage; never store credentials in memory).
- Audio engine is fully synthesized (no samples) — new sounds must fit that constraint.
- Realism changes framed as toggleable ("realism" switch) so legacy instant-stain look could remain available — pending user decision.

## Open questions & assumptions

- Should gradual-grime be default or behind a toggle?
- Persist settings/favorites to Supabase DB, or keep local-only?
- Priority order for implementation: visuals vs. mess buildup vs. sound?
- Assumption: character and scene composition stay as-is; rework is styling/behavior, not structural.