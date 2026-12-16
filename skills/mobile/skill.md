# Mobile skill

Use for native or cross-platform mobile work, including mobile games.

## Baseline mobile engineering

Check platform/SDK versions, lifecycle, process death, permissions, background restrictions, offline behavior, connectivity, accessibility, battery, memory, store requirements, and device compatibility. Test on a target emulator/device when available. Separate verified device behavior from assumptions.

## Mobile-game mode

When the task is a mobile game, establish the core loop, input model, session length, progression, failure/retry loop, content model, economy, accessibility, performance budget, save model, monetization boundaries, and target audience before expanding scope.

### Reference-first design

Before committing to a consequential mechanic, visual direction, engine, economy, or interaction pattern:
1. Inspect current successful games in the relevant genre/audience and maintained open-source games/samples when implementation details matter.
2. Use `docs/REFERENCE_SOURCES.md` as a discovery catalogue and inspect the original source/store page/repository rather than relying on a name or screenshot.
3. Record what is useful at the principle level: interaction, pacing, information hierarchy, feedback, progression, camera, input, level structure, accessibility, or technical pattern.
4. Do not clone another game's identity, characters, levels, assets, writing, music, branding, or distinctive trade dress.
5. Check licences before reusing code/assets. Public availability is not permission to reuse.
6. Prefer several references over copying one product. Synthesize an original direction that fits the actual game.

### Avoid AI-slop output

A generated implementation is not acceptable merely because it runs. Reject generic template aesthetics, arbitrary gradients/glass, inconsistent iconography, excessive badges/currencies, placeholder-looking generated art, copied hyper-casual UI, meaningless particles, and mechanics added only because they are easy to generate.

Define a small coherent art direction: shape language, typography, spacing, color roles, motion, sound/feedback, illustration rules, and asset provenance. For casual/puzzle games, the puzzle or story should dominate the screen rather than monetization chrome.

### Game-loop discipline

Prototype the smallest playable loop first and make it understandable without a long tutorial. Validate:
- the repeated player action and why the next action remains interesting;
- difficulty progression without arbitrary rule churn;
- teaching through play;
- authored versus data-driven/procedural content;
- how hundreds/thousands of levels are represented as data rather than duplicated code;
- save/resume, undo/restart, hints, deterministic seeds where useful, and save migrations.

For story-puzzle games, separate reusable puzzle engines from story/book content. Story progress, page unlocks, puzzle definitions, rewards, localization, and illustration references should be data-driven.

### Touch, accessibility and broad-age audiences

Favor large touch targets, readable type, high contrast, forgiving gestures, clear selected states, one-handed portrait layouts when appropriate, and minimal required dexterity. Never rely only on color. Support text scaling where feasible, reduced motion, sound/haptic controls, pause/resume, and obvious recovery from mistakes. Avoid hidden gestures as the only essential control.

### Economy, ads and purchases

Design fun and retention before monetization. Keep soft currency understandable and avoid unnecessary currency proliferation. Rewarded ads should be voluntary and exchangeable for a clear benefit such as a hint or optional bonus. Interstitials belong only at natural breaks and must not interrupt story reveals, puzzle reasoning, onboarding, or rapid retries. Never use deceptive close buttons, fake system UI, accidental purchase flows, or frustration engineered solely to sell relief.

Use platform-supported billing/ad SDKs, consent/privacy requirements, test-mode ad IDs during development, purchase verification where appropriate, restore-purchases behavior, failure/cancellation handling, and age-appropriate store-policy compliance. Never hard-code production secrets.

### Performance and device quality

Target stable frame pacing on representative low/mid/high devices. Budget texture/audio memory, overdraw, particles, shaders, startup time, battery, package size, and allocation spikes. Pause expensive work when backgrounded. Test interruptions, rotation if supported, low-memory recreation, audio focus, notifications/calls, and offline launches.

## Output

Provide implementation plus: core-loop specification, reference/evidence notes, content/level schema, economy/monetization boundaries when applicable, compatibility matrix, lifecycle/error-state tests, performance observations, accessibility checks, and untested device cases.
