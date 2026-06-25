# Glass Dark

An [Millennium](https://steambrew.app/) theme with **iOS-style dark glassmorphism** — frosted panels, soft rounded corners, and a customizable accent color.

![Glass Dark preview](assets/splash.png)

## Features

- Dark gray iOS-inspired palette (`#1c1c1e`, `#2c2c2e`)
- Frosted glass panels with `backdrop-filter` blur
- Styled Library, Store, Friends, notifications, and modals
- **3 customizable options** in Millennium theme settings:
  - Accent Color (color picker)
  - Glass Blur (8–32px)
  - Corner Radius (8–20px)
- No build step — pure CSS

## Prerequisites

- [Millennium](https://steambrew.app/) on Steam (Windows or Linux)

## Install

### From GitHub

```powershell
cd "$((Get-ItemProperty 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam').InstallPath)\steamui\skins"
git clone https://github.com/Kava-4/millenium-theme.git glass-dark
```

Or symlink for development:

```powershell
New-Item -ItemType SymbolicLink -Path ".\glass-dark" -Target "C:\Users\kavao\OneDrive\Desktop\millenium-theme"
```

### Enable

1. Open Steam → **Millennium** → **Client Theme**
2. Select **Glass Dark**
3. Adjust options under theme settings (accent, blur, radius)

## Development

Launch Steam with DevTools for live CSS editing:

```powershell
& "$((Get-ItemProperty 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam').InstallPath)\steam.exe" -dev
```

Right-click the Steam window → **Inspect** to find selectors. Prefer `[class*="PartialName"]` patterns because hashed class names change between Steam updates.

### File structure

| File | Scope |
| --- | --- |
| `tokens.css` | Design tokens & gpColor overrides |
| `glass.css` | Reusable glass utilities |
| `colors.css` | User-editable accent (RootColors) |
| `libraryroot.custom.css` | Main Steam client |
| `webkit.css` | Store & Community |
| `friends.custom.css` | Friends & chat |
| `notifications.custom.css` | Toast notifications |
| `bigpicture.custom.css` | Big Picture baseline |

## Publish

Themes are submitted via a **GitHub issue** on [SteamClientHomebrew/Millennium](https://github.com/SteamClientHomebrew/Millennium) ([docs](https://docs.steambrew.app/developers/submitting)). After approval, the theme appears on [steambrew.app/themes](https://steambrew.app/themes).

## Disclaimer

Unofficial theme — not affiliated with Valve or Steam Client Homebrew.

## License

MIT — see [LICENSE](LICENSE).
