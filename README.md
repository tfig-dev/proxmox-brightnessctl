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
chmod +x install.sh uninstall.sh pveb pve-brightness
sudo ./install.sh
```

The command is installed as:

```sh
/usr/local/bin/pveb
```

`pve-brightness` is also installed as a compatibility wrapper.

## Usage

Show current brightness:

```sh
pveb status
```

Read one device:

```sh
pveb screen get
pveb keyboard get
```

Set one device:

```sh
sudo pveb screen set 300
sudo pveb keyboard set 2
```

Turn one device off:

```sh
sudo pveb screen off
sudo pveb keyboard off
```

Turn both off, saving current values first:

```sh
sudo pveb both off
```

Restore saved values:

```sh
sudo pveb both restore
```

Set both explicitly:

```sh
sudo pveb both set 300 2
```

Short forms are also supported:

```sh
pveb -S
sudo pveb -s set 300
sudo pveb -k off
sudo pveb -b restore
```

Show help:

```sh
pveb --help
```

## Device Overrides

The default device paths intentionally match the working Proxmox lid setup:

```text
/sys/class/backlight/intel_backlight
/sys/class/leds/dell::kbd_backlight
```

You can override them for testing or different hardware:

```sh
PVE_BRIGHTNESS_SCREEN_DEVICE=/sys/class/backlight/other_device pveb status
PVE_BRIGHTNESS_KBD_DEVICE=/sys/class/leds/other_device sudo -E pveb keyboard set 1
```

## Uninstall

```sh
sudo ./uninstall.sh
```
