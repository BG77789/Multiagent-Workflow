# UI, Interaction and Open-Source App Reference Library

This catalogue contains additional sources supplied by the project maintainer. They are **discovery starting points**, not automatic endorsements, verified dependencies, or permission to copy code/assets.

The Researcher and relevant implementation specialist should open the exact source needed for a task, inspect its current contents, record the version/date reviewed, and evaluate fit before using it.

## UI, component, motion and visual references

Use these sources to discover interface patterns, component implementations, animation ideas, visual treatments, icons, and reusable design approaches. Select only sources relevant to the target framework and platform.

| Source | Suggested research use |
|---|---|
| [Craftwork — Components](https://craftwork.design/components) | UI component and interface-design inspiration |
| [React Bits](https://reactbits.dev) | React-oriented UI effects, components and interaction ideas |
| [Dice UI](https://diceui.com) | Component and interaction implementation reference |
| [Kokonut UI](https://kokonutui.com) | UI component and visual-pattern discovery |
| [COSS UI](https://coss.com/ui) | Component-system and interface reference |
| [Base UI](https://base-ui.com) | Component primitives and behavior; verify APIs against its official documentation |
| [Tailark](https://tailark.com) | Interface sections, layouts and landing-page patterns |
| [Motion Primitives](https://motion-primitives.com) | Motion and animation patterns; the supplied address was `motion-premitives.com`, so verify the canonical URL before relying on it |
| [Skiper UI](https://skiper-ui.com) | UI components and interaction patterns |
| [Fancy Components](https://fancycomponents.dev) | Component styling and visual effects |
| [Shaders](https://shaders.com) | Shader and graphics-effect exploration; verify the exact tool/API and platform requirements |
| [Reacticx](https://reacticx.com) | React UI and interaction reference |
| [Sketchfab](https://sketchfab.com) | 3D model discovery and visual reference; check each model's individual licence and attribution requirements |
| [SwiftPieces](https://swiftpieces.com) | Swift/SwiftUI component and interface reference |
| [DooIcons](https://dooicons.vercel.app) | Icon discovery; verify the icon set's licence and attribution terms |
| [Bytes](https://bytes.dev) | Developer/design reading and interface-related discovery; inspect the specific article or resource rather than assuming it is implementation documentation |

### How agents should use these sources

1. Search the catalogue when the task involves UI, frontend, motion, 3D, icons, shaders, or platform-specific interface design.
2. Narrow to sources matching the project's actual framework, language, platform, accessibility needs, and performance budget.
3. Inspect the exact component, example, package, model, or asset—not just a gallery screenshot.
4. Prefer official documentation and source code for API details. Confirm package names, supported versions, peer dependencies, installation steps, browser/device support, and maintenance status.
5. Evaluate accessibility, keyboard/focus behavior, responsive behavior, reduced-motion support, bundle/runtime cost, GPU cost, and fallback behavior where relevant.
6. Treat a visual reference as inspiration, not proof that its implementation is production-ready or compatible with the project.
7. Before copying code, installing a package, or using an asset, inspect its licence, attribution rules, usage restrictions, and dependency licences. A website's availability does not grant reuse rights.
8. Record the exact URL, package/model identifier, version or commit, date checked, licence evidence, and why the source fits. If any of these are unclear, report the uncertainty and do not claim it is cleared for reuse.

## Open-source application references

These repositories were supplied as examples of complete applications. They can help agents study product structure, UX flows, architecture, platform conventions, offline-first behavior, native integrations, and implementation trade-offs.

| Repository | What it is useful to investigate | GitHub-reported primary language | GitHub-reported licence |
|---|---|---:|---|
| [OpenHikes](https://github.com/ZsomborRajki/OpenHikes) | Local-first hiking app; offline maps, GPS/trail workflows, GPX and Apple-platform patterns | Swift | MIT |
| [reshot](https://github.com/LupuletiC/reshot) | Screenshot-triggered AI analysis and automation workflow | Swift | MIT |
| [BaristaNotes](https://github.com/davidortinau/BaristaNotes) | Personal coffee journal and structured note-taking app | C# | MIT |
| [LightCraft Android](https://github.com/bearcraft-studios/lightcraft-android) | Native Android photo editor with Rust implementation; native/Rust integration | Rust | Apache-2.0 |
| [Overmorrow](https://github.com/bmaroti9/Overmorrow) | Material-design weather application and weather UI patterns | Dart | GPL-3.0 |
| [FlowState](https://github.com/Markel15/FlowState) | Offline-first Android tasks, habits and notes application | Kotlin | Apache-2.0 |
| [fourpage](https://github.com/sthrnilshaaa/fourpage) | Offline EPUB/PDF reader for Android; reading and document-viewer UX | Dart | GPL-3.0 |

**Metadata note:** language and licence labels above reflect the GitHub repository metadata checked when this catalogue was added. They are not a substitute for reading the repository's current `LICENSE` file, notices, dependency licences, and asset terms. Repository contents, ownership, default branches, and licences can change.

### Repository inspection checklist

For each candidate app, the Researcher should inspect:

- README and product scope, then the actual source tree and entry points.
- Architecture, module boundaries, state management, data flow and persistence.
- Build files, framework/toolchain versions, dependencies and native integrations.
- Tests, CI workflows, release history, recent commits and open issues.
- Offline behavior, privacy/data handling, permissions and network calls where relevant.
- Accessibility, localization, responsive layouts and lifecycle handling.
- Licence file, notices, bundled fonts/icons/images/models, and transitive dependency licences.

Do not copy an entire application or assume that a repository's top-level licence covers every bundled asset or dependency. Prefer learning from architecture and interaction patterns. If code reuse is proposed, identify the exact files and their applicable licences, check compatibility with the target project's licence, preserve required notices, and ask for approval when the legal or technical implications are unclear.

## Mobile-game references

Use these as implementation/design research starting points, not as templates to clone. For commercial/current-game inspiration, inspect current store/category leaders relevant to the requested audience at task time; do not freeze a trend list into this repository.

| Source | Suggested research use |
|---|---|
| [Godot Demo Projects](https://github.com/godotengine/godot-demo-projects) | Maintained examples for 2D/3D gameplay, input, UI, physics and engine patterns; verify the branch against the selected Godot release |
| [Flame](https://github.com/flame-engine/flame) | Flutter/Dart game-engine architecture, components, input and mobile game patterns |
| [libGDX](https://github.com/libgdx/libgdx) | Mature cross-platform Java game framework; lifecycle, rendering, input, assets and platform integration |
| [WordMasterKMP](https://github.com/joreilly/WordMasterKMP) | Kotlin Multiplatform word-game reference; useful for state, shared logic and native UI trade-offs |

For each game reference, inspect the exact revision, licence, release/maintenance state, target platforms, input assumptions, rendering model, asset licences, accessibility implications and performance characteristics. When studying a commercial game, record observations only; do not copy proprietary assets, text, levels, characters, audio or source.

### Game reference workflow

1. Define the audience and one-sentence core loop before searching.
2. Find 3-5 relevant current products for interaction/pacing and 1-3 open-source/official samples for implementation evidence.
3. Extract specific principles rather than vague "make it like X" directions.
4. Produce an original synthesis with a small visual system and a mechanic/content architecture that fits the project.
5. Re-check current references when a game is updated or a new project begins; popularity and store conventions change.

## Research priority and evidence boundaries

These references complement—not replace—the existing source hierarchy:

1. Official framework/platform documentation and API references remain authoritative for supported APIs and platform behavior.
2. Standards, specifications, security advisories and official release notes remain authoritative for their respective claims.
3. Source repositories, tests and CI provide implementation evidence for the exact revision inspected.
4. The UI/component catalogues provide candidate patterns and examples; verify implementation details at the source.
5. Community write-ups and showcase pages are discovery aids, not sole evidence for consequential claims.

A component gallery screenshot does not establish accessibility, performance, maintainability, security, or compatibility. A repository badge or README claim does not establish that the current checkout builds. Agents must distinguish what they observed from what they inferred.

## Maintenance

When adding future sources, include a short description of the intended research use and keep categories clear. Remove or mark broken links, note renamed canonical URLs, and periodically re-check source availability. Do not silently turn this catalogue into an allowlist of approved packages or assets.
