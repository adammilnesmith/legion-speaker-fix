# Lenovo Legion Pro 7 16IRX8H — Linux Speaker Fix

Fixes internal speakers producing no sound on Linux for the Lenovo Legion Pro 7 16IRX8H.

## Problem

This laptop uses a TI TAS2781 smart amplifier connected via I2C to a Realtek ALC287 codec. The TAS2781 enters runtime suspend when idle, losing its DSP firmware state. The kernel does not properly restore it, resulting in silent speakers. Headphones and Bluetooth audio are unaffected.

## What the fix does

- Disables HDA Intel power saving (`power_save=0`)
- Disables TAS2781 runtime suspend (keeps the amplifier always on)
- Forces a TAS2781 DSP firmware reload
- After suspend/resume: re-applies the above and restarts PipeWire

## Install

```bash
git clone https://github.com/adammilnesmith/legion-speaker-fix.git
cd legion-speaker-fix
sudo ./install.sh
```

## Uninstall

```bash
cd legion-speaker-fix
sudo ./uninstall.sh
```

## Tested on

- **Laptop**: Lenovo Legion Pro 7 16IRX8H (82WQ)
- **OS**: Fedora 43
- **Kernel**: 6.18.12-200.fc43.x86_64
- **Audio**: PipeWire 1.4.10, Realtek ALC287 + TI TAS2781

## How it works

Two systemd services are installed:

- `tas2781-fix.service` — runs at boot to disable power saving and reload firmware
- `tas2781-resume.service` — runs after suspend/resume to restore audio

Both call `/usr/local/bin/tas2781-fix`, which writes to sysfs to disable power management for the HDA controller and TAS2781 amplifier, then triggers a firmware reload via ALSA.

## References

- [LenovoLegionLinux](https://github.com/johnfanv2/LenovoLegionLinux) — community driver project
- [Lenovo Forum: Audio issues on 16IRX8H](https://forums.lenovo.com/t5/Ubuntu/Ubuntu-and-legion-pro-7-16IRX8H-audio-issues/m-p/5210709)
- [Manjaro Forum: Speaker fix](https://forum.manjaro.org/t/finally-got-sound-working-on-lenovo-legion-pro-7-16arx8h/164447)
- [TI E2E: TAS2781 Linux drivers](https://e2e.ti.com/support/audio-group/audio/f/audio-forum/1208376/tas2781-tas2781s-linux-drivers-for-lenovo-laptops)
