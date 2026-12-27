# EasyGuildBlock Addon

## Overview
The EasyGuildBlock addon is a lightweight World of Warcraft addon that automatically blocks unsolicited guild invitations every time you log into the game. This is useful for players who prefer to play solo or want to avoid random guild spam.

## Features
* Automatically blocks guild invites upon logging into the game.
* Helps reduce unwanted interruptions while playing.
* Simple default behavior — install and forget. Optional timed invitation allowance via slash commands.

## Installation
* Download the Addon: Download the ZIP file containing the addon.
* Extract the ZIP File: Unzip the downloaded file into your WoW client's `Interface/AddOns/` directory (`_retail_/Interface/AddOns/` for Retail or `_forever_/Interface/AddOns/` for WoW Forever live).
* Check the folder structure: The files must be directly inside `Interface/AddOns/EasyGuildBlock/`, without an extra nested folder.
* Verify Installation: Restart World of Warcraft or reload your UI (/reload in the chat).
* Enable Addon: Ensure that "EasyGuildBlock" is checked in the AddOns list on the character select screen.

## Usage
By default, the addon automatically blocks incoming guild invitations every time you log into the game. No configuration is required unless you want to temporarily accept invites.

### Temporary invites

- `/egb allow` allows guild invitations for five minutes.
- `/egb allow 10` allows them for ten minutes (1–60 whole minutes).
- `/egb block` immediately cancels the allowance and restores blocking.
- `/egb status` displays the configured allowance; `/easyguildblock` is another command prefix.

The expiry is saved per character as an absolute timestamp. Reloading or logging in before expiry resumes the remaining time rather than restarting it. Login after expiry restores blocking; a missing or invalid clock prevents an allowance. While online the expiry is checked approximately once per second; there is no active timer outside the allowance. The addon uses the original Blizzard guild-invite setter and verifies the state when a getter is available; if the API refuses a change, it reports that rather than claiming success. Always check the in-game setting if an API failure occurs.

Run `lua tests/smoke.lua` from the repository root for offline mock checks of login, expiry, reload, invalid states, temporary allowance and the manual block. Live invitations require in-game verification.

## WoW Forever compatibility
The addon targets the WoW Forever live interface `16001` (client 1.60.1). The package includes `EasyGuildBlock_Camelot.toc`, and the base TOC also declares interface `16001` alongside Retail as a loading fallback.

Forever exposes the existing `SetAutoDeclineGuildInvites(true)` API, so the addon uses the same login handler on all supported clients. Interface metadata and API availability have been checked against published client sources; actual login and invite blocking still need verification in the game.

To verify in Forever, log in or run `/reload`, then run `/dump GetAutoDeclineGuildInvites()`. It should return `true`. Have another player send a guild invitation to a character without a guild and confirm that no invitation popup appears.

## Support
If you encounter any issues or have suggestions for improvements, feel free to reach out or submit an issue via the addon's repository page.

## Contribution
Contributions are welcome! If you'd like to contribute, please fork the repository and submit a pull request with your proposed changes or improvements.

## License
This addon is released under the GPL-3.0 License. You are free to use, modify, and distribute it as you see fit.
