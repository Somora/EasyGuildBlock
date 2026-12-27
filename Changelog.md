# EasyGuildBlock Changelog
All notable changes to this project will be documented in this file.

## Version 1.15

- Add temporary invitation allowance with /egb allow [minutes], default 5.
- Persist an absolute expiry per character; restore blocking when expired or via /egb block.
- Add status/help and mock tests for reload, expired timestamps, invalid durations and unavailable APIs.

## Version 1.14

- Target Retail 12.1.7 (interface 120107); validated with mock regression tests, not in-game. Update existing Classic client interface values to their current builds.
- Correct the case-sensitive packaging exclusion for the changelog; add login/API-availability regression checks.
- Include the existing repository license and exclude development tests from the runtime package.

## Version 1.13 (2026-10-15):
- Updated the Retail interface version to 120105 for WoW 12.1.5.
- Updated the addon version to 1.13 across all client TOCs.

## Version 1.12 (2026-10-08):
- Added WoW Forever beta support for interface 16001 with a Camelot TOC and a base TOC fallback.
- Retained the existing login handler, using the guild invite blocking API exposed by Forever.
- Updated installation instructions and added an in-game verification procedure for Forever.

## Version 1.0 (2025-07-16):
- Initial release of EasyGuildBlock.
- Automatically enables block guild invites upon logging into the game.

## Version 1.01 (2025-07-17)
- Now uses the official SetAutoDeclineGuildInvites(true) API function for improved compatibility and reliability.
- Replaced deprecated or removed CVar logic from earlier version.

## Version 1.02 (2025-07-23)
- Added support for Mists of Pandaria Classic.

## Version 1.03 (2025-08-29):
- Updated addon for The War Within build version 110205. (Ghosts of K'aresh)

## Version 1.04 (2025-09-24):
- Changed TOC version from 110205 to 110200, incompatibility with client.
- Changed TOC to three files -> Retail, MoP and Classic

## Version 1.05 (2025-12-07):
- Updated addon for The War Within build version 110207. (The Warning)

## Version 1.06 (2026-01-16):
- Updated addon for The Burning Crusade Anniversary version 20505.

## Version 1.07 (2026-02-22):
- Updated addon for Midnight build version 120001.

## Version 1.08 (2026-04-15):
- Optimized login handling by unregistering the event and clearing the handler after it runs.
- Removed the named global frame to keep the addon footprint smaller.
- Added a defensive API check to avoid Lua errors on unsupported clients.

## Version 1.09 (2026-04-22):
- Updated addon for Midnight build version 120005.

## Version 1.10 (2026-06-17):
- Updated addon for Midnight build version 120007.

## Version 1.10.1 (2026-06-17):
- Fixed the CurseForge packaging changelog path in `.pkgmeta`.

## Version 1.11 (2026-08-12):
- Updated addon for Midnight build version 120100.
