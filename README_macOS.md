# Parabolic for macOS (Apple Silicon Build)

This is a custom build of [Parabolic](https://github.com/NickvisionApps/Parabolic) for macOS on Apple Silicon (M1/M2/M3 chips).

## Prerequisites
You need these dependencies installed via **Homebrew**:

1.  Open Terminal.
2.  Run the following command:
    ```bash
    brew install gtk4 libadwaita blueprint-compiler ffmpeg yt-dlp
    ```
    *Note: Ensure `yt-dlp` is up-to-date (version 2026.2.4 or later) to avoid "403 Forbidden" errors.*

## How to Run
Simply double-click the **`Parabolic.command`** file in this folder.

Alternatively, running `./run.sh` in the terminal also works.

## Troubleshooting
### "Sign in to confirm you're not a bot"
If YouTube downloads fail with this message:
1.  Install a "Get cookies.txt LOCALLY" extension in your browser.
2.  Export your YouTube cookies to a file named `cookies.txt`.
3.  Open Parabolic -> **Preferences** -> **Downloader**.
4.  In the **Cookies File** field, select your `cookies.txt`.

### "App is damaged" or "Unidentified Developer"
Since this is a self-built app unsigned by Apple:
1.  Right-click `Parabolic.command` -> Open -> Open.
2.  Or check System Settings -> Privacy & Security -> Allow Anyway.

## Build Modifications
This build includes fixes for:
-   **Library Loading**: Reroutes Linux shared libraries to macOS Homebrew paths.
-   **.NET Compatibility**: Downgraded to target .NET 9.0 (built with local SDK).
-   **yt-dlp Fixes**: Patched source code to remove incompatible flags.

Enjoy!
