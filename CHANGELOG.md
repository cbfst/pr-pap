# CHANGELOG

All notable changes to Privacy & Anonymity Patch.

## v3.1.0 [16-DEC-2026] — LATEST
- Added an interactive menu (TUI) for SSH/terminal, opened with `pap`.
- Built-in web terminal in the admin panel: no second login and password, the P&A Patch menu runs right in the browser.
- The P&A Patch on/off switch is the first item, with the state shown on the same line.
- Submenus start with a `Menu: …` title, so the current screen is always clear.
- The IMEI mode is shown in the header and submenu; `[3]` pins the current number without changing it.
- A one-time IMEI change (`[1] Change IMEI automatically (now and once)`) warns when the “every boot” mode is on and does not turn it off.
- Turning P&A off pins the current IMEI.
- Menu order: IMEI management before Router IDs.
- Every submenu has a `[r] Reboot | [esc] Back | [0] Exit` row, so no trip back to the main menu is needed.
- Commands are marked with a green `commands:` label, and `INFO:` always closes the screen after the key row.
- Installation and update ask for an access key (ключ доступа) instead of a decryption password.
- TTL fixation switch: 64, 128, any value or off, IPv4 only; removed with P&A.
- The IMEI from before install is stored and can be restored from the IMEI submenu.
- The IDs table shows the previous values in an optional third column, toggled with `[p]`.
- Randomized addresses are applied once the network is up, so they change on every boot.
- Router IDs are shown as a table of current and factory values, so a substitution is visible.
- The factory IMEI is set with the CLI command `--set-factory-imei`.
- IMEI management shows the current and factory number with three change modes: now, every boot, manual.
- Manual IMEI entry: exactly 15 digits, remaining counter, checksum warning, confirmation, applied at once.
- P&A Patch update from the menu: license and version check, one-step reinstall.
- Status shows version, device, firmware, patch state, MAC, license and updates.
- Removal with the factory MAC restored or the current one kept.
- Reboot from the menu in one step, and exit.

## v3.0.0 [09-DEC-2026]
- Overall stability improvements.
- Fault-tolerant installation with a self-check pass.
- Added the [IronUpdate](https://codeberg.org/cbfst/pr-ironupdate) tool.
- Eliminated previously recurring installation errors and failures.
- Minimal, concise installation progress with a percentage.
- Fixed CPU architecture display and translation.
- Added Spanish and German installer languages.
- Removed the intrusive stock update popup (GL.iNet firmware).

## v3.0.0-beta [08-AUG-2025]
- Smart Device Randomization: hostname, vendor, model, architecture, platform.
- Smart IMEI Randomization with an on-screen notification showing the old and new IMEI.
- Compatibility with firmware 4.3.8 (2023-09-19) through 4.3.26 (2025-04-08).
- Multiple one-click installation methods.

## v2 [12-2023] — internal build, not released
- Five scripts merged into one installer.

## v1 [04-2022] — internal build, not released
- Five separate scripts: random IMEI, random BSSID, random hostname, random MAC,
  connection log cleanup, GPS off.
