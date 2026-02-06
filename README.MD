# Keyboard Disabling Script for Ubuntu

A lightweight bash utility to toggle your laptop's internal keyboard on and off. This is specifically designed for **Ubuntu (Wayland & X11)** sessions where standard `xinput` commands often fail or provide "XI_BadDevice" errors.

## Why this script?
On modern Ubuntu versions (22.04+), the default **Wayland** display server prevents standard tools from modifying input devices. This script uses [evtest](https://manpages.ubuntu.com) to "grab" the keyboard device at the kernel level, effectively disabling it for the OS without requiring a reboot.

## Prerequisites

You must have `libinput-tools` and `evtest` installed to identify and intercept the keyboard hardware.

```bash
sudo apt update && sudo apt install libinput-tools evtest procps -y
```

## Installation & Setup
1. Clone the repository:
```bash
git clone https://github.com
cd keyboard_disabling_script_for_ubuntu
```

2. Make the script executable:
```bash
chmod +x toggle_keyboard.sh
```
3. Run the script:
```bash
./toggle_keyboard.sh
```

## Desktop Shortcut (The "Button")
To create a clickable button on your desktop:
1. Copy the ToggleKbd.desktop file to your Desktop:
```bash
cp ToggleKbd.desktop ~/Desktop/
```

2. Right-click the file on your desktop and select "Allow Launching".
3. The icon will change, and you can now double-click it to toggle your keyboard.
## How it Works
- **Detection:**   It scans libinput for the "AT Translated Set 2 keyboard" (common for most laptops).
- **Disabling:** It starts a background evtest --grab process. This "grabs" all keyboard events so the OS never receives them.
- **Enabling:** It identifies the specific PID (Process ID) of the grabber and terminates it, restoring normal function.
## Notes
**Root Access:** The script requires sudo because it interacts directly with /dev/input/ hardware.
**Recovery:** If something goes wrong, running `sudo pkill evtest` in a terminal (using an external keyboard or mouse/on-screen keyboard) will immediately re-enable your internal keyboard.
## Contributing
Feel free to fork this repo or submit a PR if you have improvements for different laptop hardware configurations!