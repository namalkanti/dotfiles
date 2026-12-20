# Task: Setup Ly Display Manager with AwesomeWM and Vi Mode

**Status**: Draft — Ready for execution

## Context
- Goal: Replace existing graphical display manager (e.g. LightDM) with `ly`, a lightweight TUI display manager on Arch Linux.
- Target session: `awesome` window manager via X11 (`/usr/share/xsessions/awesome.desktop`).
- Key requirement: AwesomeWM must be remembered as the default session across reboots.
- Dependencies: `ly` requires `xorg-xauth` to authenticate and run X11 sessions.
- Systemd integration: Modern `ly` uses template units (`ly@tty2.service`) to keep TTY1 clean for boot messages.

## Design Decisions
- **Target TTY2 (`ly@tty2.service`)**: Standard recommendation on Arch to avoid interference with kernel/boot messages on TTY1.
- **Session persistence via `save = true`**: Ly persists the last selected user and session to disk across reboots. Selecting `awesome` on the first interactive login sets it as the default indefinitely.
- **Minimal Nord aesthetic**: Match AwesomeWM's Nord palette with `#2E3440` background, `#D8DEE9` text, and `#88C0D0` frost-cyan border. Suppress noisy key hints and version tags.
- **Enable Vi keybindings**: Set `vi_mode = true` and `vi_default_mode = normal` for modal terminal navigation (`j`/`k` to navigate fields, `h`/`l` to cycle sessions, `i` to type, `Esc` to exit insert mode).
- **Hide keyboard lock warnings**: Set `hide_keyboard_locks = true` to suppress console ioctl errors when lock state cannot be queried.

## Key Sources
- `/etc/ly/config.ini` — Main Ly configuration file.
- `/usr/lib/systemd/system/ly@.service` — Template systemd service file for Ly.
- `/usr/share/xsessions/awesome.desktop` — X11 session desktop entry for AwesomeWM.

## Proposed Steps

1. **Verify dependencies and existing display manager** (INVESTIGATION)
   - Goal: Identify the running display manager and ensure required packages exist on the system.
   - Status (Step 1): TODO
   - Approach:
     - Check active display manager unit: `systemctl status display-manager.service`.
     - Verify packages: `pacman -Q ly xorg-xauth awesome`.
     - Install missing packages if necessary: `sudo pacman -S --needed ly xorg-xauth awesome`.
   - Sources:
     - `systemctl status display-manager.service`

2. **Configure Ly options in config.ini** (EXECUTION)
   - Goal: Configure session saving, Vi mode, and clean UI settings.
   - Status (Step 2): TODO
   - Approach:
     - Edit `/etc/ly/config.ini` to set:
       - `save = true` (ensures desktop selection persists).
       - `vi_mode = true` (enables vi keybindings).
       - `vi_default_mode = normal` (starts in normal navigation mode).
       - `hide_keyboard_locks = true` (avoids TTY LED ioctl warnings).
       - `animation = none` (clean, no animations).
       - `bg = 0x002E3440` (Nord0 dark background).
       - `fg = 0x00D8DEE9` (Nord4 light text).
       - `border_fg = 0x0088C0D0` (Nord8 frost cyan accent).
       - `hide_key_hints = true` and `hide_version_string = true` (clean minimalist UI).
       - `clock = %a %b %d  %H:%M` (subtle timestamp).
       - `text_in_center = true` (centered UI text).
   - Sources:
     - `/etc/ly/config.ini`

3. **Switch display manager services** (EXECUTION)
   - Goal: Swap active display manager to Ly on TTY2 without starting it inside an existing X session.
   - Status (Step 3): TODO
   - Approach:
     - Disable the currently active display manager (e.g., `sudo systemctl disable lightdm.service` or `gdm`/`sddm`).
     - Enable the Ly template unit: `sudo systemctl enable ly@tty2.service`.
     - Do not start the service immediately within a running X session; initiate a system reboot instead.
   - Sources:
     - `/usr/lib/systemd/system/ly@.service`

4. **First boot login and session verification** (INVESTIGATION)
   - Goal: Verify Ly launches on TTY2, set AwesomeWM as default, and verify persistence.
   - Status (Step 4): TODO
   - Approach:
     - Reboot machine (`sudo reboot`).
     - At Ly prompt, navigate to the `Desktop` field (`k` or Up arrow).
     - Cycle sessions (`h`/`l` or Left/Right arrow) until `awesome` is displayed.
     - Switch to password (`j` or Down arrow), press `i` if in vi mode, enter credentials, and log in.
     - Verify that Bluetooth and tray items start normally (handled by `~/.config/awesome/autostart.lua`).
     - Reboot a second time to confirm `awesome` remains selected by default without manual intervention.
   - Sources:
     - `/etc/ly/config.ini`
     - `~/.config/awesome/autostart.lua`

## Notes
- Do not run `systemctl start ly@tty2.service` while inside an active X11 session, as conflicting X servers will crash or cause display lockouts.
- Autostarted background services (e.g. `bluetoothd`, NetworkManager, `blueman-applet`) operate independently of the display manager.
