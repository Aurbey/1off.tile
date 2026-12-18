# Roadmap

| Version | Milestone |
| --- | --- |
| 0.0.1 | Visual Identity |
| 0.0.2 | Settings Interface |
| 0.0.3 | Workspace Layouts |
| 0.0.4 | Snap Panel |
| 0.0.5 | Window Rules |
| 0.0.6 | App Intents & System Integration (Siri, Shortcuts, Spotlight) |
| 0.0.7 | Performance & Quality |
| 0.1.0 | MVP |

This is the 1off.tile development roadmap, not a list of released features.
Version 0.0.1 is available only as a local build from source.

Product work starts from `main`. Upstream changes are reviewed separately
on integration branches. Versions after 0.0.1 are planned, not implemented.

## Future research (no version assigned)

- Pin Mode: study Rectangle Pro's publicly documented behavior and compare it with the current app-side space reservation. Evaluate whether an opt-in always-on-top mode is feasible with supported macOS APIs; no always-on-top behavior is promised in 0.0.1.
- Native CLI: explore a supported command-line interface for window management.
- MCP: explore a permissioned local interface for compatible clients.
- Review additional interface languages after MVP stabilization.

## Open 0.0.1 validation

- Configuration import has not been manually verified.
- Text is clipped in the authorization window.
- Launch at the next macOS sign-in remains unverified.
