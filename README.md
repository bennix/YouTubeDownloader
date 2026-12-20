# Parabolic (Unofficial macOS Apple Silicon Build)

This is a modified build of [NickvisionApps/Parabolic](https://github.com/NickvisionApps/Parabolic) specifically optimized for **macOS with Apple Silicon (M1/M2/M3/M4 chips)**.

**Note**: This is **NOT** the original version. It has been patched to resolve compatibility issues on macOS.

## 🍎 Why this version?
The original project targets Linux/Windows conventions which cause crashes on macOS. This fork includes:
-   **Library Fixes**: Correctly loads Homebrew-installed libraries (`libadwaita`, `gtk4`) instead of Linux `.so` files.
-   **Architecture Support**: compiled specifically for `osx-arm64`.
-   **.NET 9 Compatibility**: Downgraded from the experimental .NET 10 to the stable .NET 9.
-   **yt-dlp Patches**: Fixed executable handling and argument parsing for macOS `yt-dlp`.

## 🚀 How to Use

### 1. Install Dependencies
You need to install the required libraries using [Homebrew](https://brew.sh/):

```bash
brew install gtk4 libadwaita blueprint-compiler ffmpeg yt-dlp
```
*Ensure `yt-dlp` is version 2026.2.4 or newer to avoid "403 Forbidden" errors.*

### 2. Run the App
Simply double-click the **`Parabolic.command`** script in the root folder.
Or run it via terminal:
```bash
./Parabolic.command
```

## 🛠 Troubleshooting

### "Sign in to confirm you're not a bot"
If YouTube downloads fail, it's due to YouTube's anti-bot protection.
1.  Install the "Get cookies.txt LOCALLY" browser extension.
2.  Export `cookies.txt` from YouTube.
3.  In Parabolic: **Preferences** -> **Downloader** -> **Cookies File** -> Select your file.

### "App is damaged" or "Unidentified Developer"
Since this build is not signed by Apple:
1.  Right-click `Parabolic.command` -> **Open**.
2.  Click **Open** in the dialog.
3.  (Or go to System Settings -> Privacy & Security -> Allow Anyway).

## 🔗 Credits
-   Original Application: [NickvisionApps/Parabolic](https://github.com/NickvisionApps/Parabolic)

[MITNC-1.0](LICENSE) · [Independent work by bennix only / 仅限 bennix 可独立授权的原创内容](LICENSING.md)

## Official distribution territory and assumption of risk

**Worldwide distribution excluding the European Economic Area (EEA).** The maintainer offers this non-commercial community release outside the EEA. The maintainer distributes this release free of charge, does not display advertisements in it, and does not collect or monetize users’ personal data in connection with its distribution. The EEA comprises the Member States of the European Union, Iceland, Liechtenstein and Norway. The maintainer does not offer official installers, system images, pre-built binaries, binary updates or support to persons located in the EEA. If you are located in the EEA, please do not download these materials from the maintainer’s official distribution channels.

**Source code and future releases.** The license accompanying each version governs that version. For any future version expressly released under separate terms excluding the EEA, persons located in the EEA must not download, clone or compile the covered source code to the extent provided by those terms and permitted by applicable law. This notice preserves rights already granted, including rights under applicable open-source and third-party licenses.

**Disclaimer and user responsibility.** To the fullest extent permitted by applicable law, the software and associated materials are provided “as is,” without warranty of any kind. Users assume the risks of their own acquisition, compilation, installation and use, and are responsible for complying with laws applicable to their conduct. Back up important data, isolate experimental workflows and verify automated output. To the fullest extent permitted by law, the maintainer disclaims liability for loss of data, damage to systems or other loss arising from such use. Mandatory statutory rights and liability that cannot lawfully be excluded remain unaffected.
