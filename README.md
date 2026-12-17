# DiRT Rally 2.0 Triple Screen

English | [日本語](README.ja.md)

**Starts DiRT Rally 2.0 stretched across all of your monitors.** For the Steam version on Windows. It does not use NVIDIA Surround, and there is nothing else to install.

## Install

1. Download `DiRT-Rally-2.0-Triple-Screen-<version>.zip` from the [latest release](https://github.com/kotaooka/dirt-rally-2-triple-screen/releases/latest)
2. Extract it anywhere you like, and keep the `.cmd` and `.ps1` files in the same folder
3. If you have never started the game, start it once and quit

If Windows shows a warning the first time you open it, choose "More info", then "Run anyway".

## Use

Quit the game, then double-click `DiRT Rally 2.0 Triple Screen.cmd`. It starts the game through Steam, removes the window border and spreads the window across all screens. The black window closes by itself about 30 seconds after the game is in place, or when you quit the game.

If the game is already running, it only fits the window and leaves the settings alone.

## Changes to the game settings

Before starting the game, it changes these values in `My Games\DiRT Rally 2.0\hardwaresettings\hardware_settings_config.xml` in your Documents folder:

- Resolution: the total size of all your screens (5760x1080 for three 1920x1080 monitors)
- Fullscreen: off
- `force` of `eyefinity`: `3x1` when you have three screens

The file as it was before the first change is kept next to it as `hardware_settings_config.xml.before-triple-screen`. To go back, quit the game, delete `hardware_settings_config.xml`, and rename the kept file to `hardware_settings_config.xml`.

## Limitations

- Your screens must sit side by side in one row and have the same height
- The side screens show a wider version of the front view. The picture is not corrected for the angle of your monitors

## License

[MIT License](LICENSE). This is an unofficial tool and is not affiliated with Codemasters or EA.
