# Proxmox Brightnessctl

Small Linux command for controlling the same screen and keyboard backlight devices used by [`proxmox-lid-backlight`](https://github.com/tfig-dev/proxmox-lid-backlight).

This is a companion utility, not a fork in the GitHub sense. The lid project automates open and close events through `acpid`; this project gives you a command you can run locally on the Proxmox/Debian host.

Tested target hardware:

- Dell Latitude 5401 running Proxmox/Debian
- Screen backlight: `/sys/class/backlight/intel_backlight`
- Keyboard backlight: `/sys/class/leds/dell::kbd_backlight`

## Install

Copy the repository to the Proxmox server, then run:

```sh
chmod +x install.sh uninstall.sh pve-brightness
sudo ./install.sh
```

The command is installed as:

```sh
/usr/local/bin/pve-brightness
```

## Usage

Show current brightness:

```sh
pve-brightness status
```

Read one device:

```sh
pve-brightness screen get
pve-brightness keyboard get
```

Set one device:

```sh
sudo pve-brightness screen set 300
sudo pve-brightness keyboard set 2
```

Turn one device off:

```sh
sudo pve-brightness screen off
sudo pve-brightness keyboard off
```

Turn both off, saving current values first:

```sh
sudo pve-brightness both off
```

Restore saved values:

```sh
sudo pve-brightness both restore
```

Set both explicitly:

```sh
sudo pve-brightness both set 300 2
```

## Device Overrides

The default device paths intentionally match the working Proxmox lid setup:

```text
/sys/class/backlight/intel_backlight
/sys/class/leds/dell::kbd_backlight
```

You can override them for testing or different hardware:

```sh
PVE_BRIGHTNESS_SCREEN_DEVICE=/sys/class/backlight/other_device pve-brightness status
PVE_BRIGHTNESS_KBD_DEVICE=/sys/class/leds/other_device sudo -E pve-brightness keyboard set 1
```

## Uninstall

```sh
sudo ./uninstall.sh
```
