# Setup Ly Display Manager with AwesomeWM and Vi Mode

**Type**: Feature
**Started**: 2026-12-20
**Completed**: 2026-12-20
**Status**: Complete
**Value**: Medium

## SUMMARY
Replaced LightDM with Ly TUI display manager configured for AwesomeWM on Arch Linux. Ly is enabled as a systemd template unit on TTY2 (`ly@tty2.service`), styled with a Nord color palette, and configured with vi keybindings and session persistence.
[END_SUMMARY]

## KEY_DECISIONS
- **Target TTY2 via `ly@tty2.service`**: Avoids interference with kernel and boot log messages on TTY1.
- **Session persistence via `save = true`**: Ly automatically remembers the last logged user and session (`awesome`), persisting across reboots without hardcoding.
- **Nord aesthetic & clean UI**: Palette configured with `#2E3440` background, `#D8DEE9` text, and `#88C0D0` frost cyan border; disabled version strings, animations, and key hints.
- **Vi modal navigation**: Enabled `vi_mode = true` with `vi_default_mode = normal` for standard modal terminal navigation.
[END_KEY_DECISIONS]

## KEY_LEARNINGS
- Starting `ly@tty2.service` directly while inside an active LightDM/X11 session risks display lockouts or X server collisions; cleanly disabling LightDM, enabling `ly@tty2.service`, and rebooting ensures clean transition.
- Setting `hide_keyboard_locks = true` avoids console ioctl errors on TTYs where lock state cannot be directly queried.
[END_KEY_LEARNINGS]

## What Was Built
- Configured `/etc/ly/config.ini` for Nord theme, Vi mode, centered text, clean clock, and suppressed noisy hints/warnings.
- Disabled `lightdm.service` and enabled `ly@tty2.service`.
- Verified AwesomeWM X11 session launch, PAM authentication, keyring unlock, and session persistence across boots.

## Key Decisions (Detailed)
- **Target TTY2 (`ly@tty2.service`)**: Arch package provides `ly@.service` template unit. TTY2 keeps TTY1 dedicated to boot logs.
- **Session persistence (`save = true`)**: Allows user to cycle to `awesome` once; subsequent boots default directly to it.
- **Vi mode navigation**: `j`/`k` to navigate fields, `h`/`l` to cycle desktop sessions, `i` to enter insert mode for password entry, `Esc` to return to normal mode.

## Key Learnings (Detailed)
- `ly` requires `xorg-xauth` for launching X11 desktop sessions like AwesomeWM.
- Desktop session entries are discovered automatically from `/usr/share/xsessions/`.

## Critical Files
- `/etc/ly/config.ini` — Ly configuration file with visual theme and navigation settings.
- `/usr/lib/systemd/system/ly@.service` — Systemd service template unit for Ly.
- `/usr/share/xsessions/awesome.desktop` — Desktop session entry for AwesomeWM.

## History Highlights
- **2026-12-20**: Verified dependencies (`ly`, `xorg-xauth`, `awesome`).
- **2026-12-20**: Configured `/etc/ly/config.ini`.
- **2026-12-20**: Disabled `lightdm.service` and enabled `ly@tty2.service`.
- **2026-12-20**: Rebooted and verified seamless TTY2 launch and AwesomeWM login.

## Future Considerations
- If Wayland compositors (e.g., River, Sway) are evaluated later, ensure `/usr/share/wayland-sessions/` entries exist; Ly natively enumerates both X11 and Wayland sessions.
