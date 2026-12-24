<div align="center">

# 🎮 TRL TEAM script™

**The ultimate multi-game Roblox hub — one script, endless possibilities.**

[![Version](https://img.shields.io/badge/version-3.0-red?style=for-the-badge&logo=github)](https://github.com/Taimdev9/TRL-TEAM-script)
[![License](https://img.shields.io/badge/license-MIT-blue?style=for-the-badge)](LICENSE)
[![Roblox](https://img.shields.io/badge/platform-Roblox-white?style=for-the-badge&logo=roblox)](https://www.roblox.com)
[![Lua](https://img.shields.io/badge/language-Lua-2C2D72?style=for-the-badge&logo=lua)](https://www.lua.org)

</div>

---

## 📖 About

**TRL TEAM script™** is a lightweight, feature-rich Roblox hub that combines **6 powerful tools** into a single sleek interface. Built with a neon red/black/white theme, it features a spinning loading screen, 6 game cards, and per-game independent UIs.

Whether you're playing piano games, grinding obbies, farming tycoons, or just want some quality-of-life tools — this hub has you covered.

---

## ✨ Features

| | Tool | Description |
|---|------|-------------|
| 🎹 | **Auto Piano** | 10 built-in songs, speed control, mobile Jump & Walk |
| 🏃 | **Obby Helper** | Speed · Jump · InfJump · Noclip · Fly · Save/TP |
| 💰 | **Tycoon Farm** | Auto-collect cash for *Become a Billionaire* |
| ⚡ | **Universal** | ESP · InfJump · Anti-AFK · Fly · TP to nearest |
| 🖱️ | **Auto Clicker** | Auto clicks with adjustable speed |
| 📊 | **HUD Tools** | Live FPS · Ping · Players counter |

### 🎨 UI Highlights
- 🔴 **Neon red/black/white** theme with glowing borders
- ⏳ **Animated loading screen** with spinning circle
- 📱 **Auto device detection** (Desktop vs Mobile)
- 🪟 **Window controls** — Minimize / Close
- 🎴 **Draggable cards** — hover glow effects
- 📐 **Rectangular layout** — clean, modern, non-intrusive

---

## 🚀 Installation

### Option 1: Direct load (recommended)

Paste this into any Roblox executor:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Taimdev9/TRL-TEAM-script/main/main.lua"))()
```

### Option 2: Short loader

Save `loader.lua` and execute it, or paste this:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Taimdev9/TRL-TEAM-script/main/loader.lua"))()
```

---

## 📦 Usage

1. Execute the script in Roblox
2. Wait ~2 seconds for the **loading screen**
3. The **hub window** appears with 6 game cards
4. Click any card to launch that tool
5. Each tool opens its own independent panel with a `×` button to close

### 🎹 Piano Quick Start

1. Click **Piano** card
2. Select a song from the dropdown (10 available)
3. Click **▶ Play**
4. Use **Pause** / **Stop** / **Speed** as needed
5. On mobile: use **JUMP** and **+ / −** for walk speed

---

## 🎵 Included Songs

| # | Song | Length |
|---|------|--------|
| 1 | Golden Hour | Long |
| 2 | Verity Phonk | Short |
| 3 | Another Love | Full |
| 4 | Golden (hunter/x) | Long |
| 5 | Halloween Theme | Full |
| 6 | Raining Tacos | Medium |
| 7 | bad guy | Long |
| 8 | Mr Bean Theme | Short |
| 9 | GOLDEN BROWN X LOVE STORY | Very Long |
| 10 | Love Story | Full |

> All songs work with **Virtual Piano games** (Visual Pianos, Piano Rooms, Tac's Piano Stuff, etc.)

---

## ⚠️ Important Notes

- **Window focus** — The Roblox window **must stay focused** while playing piano (input simulation)
- **Anti-cheat risk** — Some games detect speed/fly/noclip. Use an **alt account**, not your main
- **Tycoon Farm** — Only works in *Become a Billionaire* (uses its specific `V20` remote)
- **Remotes required** — Some tools need the game's remotes to exist (e.g., Piano needs a keyboard game)
- **Mobile support** — Tested on Android; iOS may have differences

---

## 📁 Repository Structure

```
TRL-TEAM-script/
├── README.md              ← This file
├── loader.lua             ← Short loader
├── main.lua               ← Hub UI (loading screen + cards)
└── games/
    ├── piano.lua          ← Auto Piano (10 songs)
    ├── obby.lua           ← Obby Helper
    ├── tycoon.lua         ← Tycoon Farm
    ├── universal.lua      ← Universal Enhancer
    ├── autoclicker.lua    ← Auto Clicker
    └── hud.lua            ← HUD Tools
```

---

## 🛠️ Tech Stack

- **Language:** Lua (Luau)
- **Platform:** Roblox
- **Services Used:**
  - `VirtualInputManager` — keyboard/mouse simulation
  - `TweenService` — smooth UI transitions
  - `RunService` — per-frame updates (fly, noclip, HUD)
  - `UserInputService` — device detection, hotkeys
  - `ReplicatedStorage` — remote access

---

## 🤝 Contributing

Found a bug? Want a new tool? Open an issue or submit a pull request!

1. Fork the repo
2. Create a feature branch (`git checkout -b feature/new-tool`)
3. Commit your changes (`git commit -m "Add new tool"`)
4. Push to the branch (`git push origin feature/new-tool`)
5. Open a Pull Request

---

## 📜 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## 👤 Author

**Taimdev9** — *TRL TEAM*

- 🔗 GitHub: [@Taimdev9](https://github.com/Taimdev9)
- 📦 Repo: [TRL-TEAM-script](https://github.com/Taimdev9/TRL-TEAM-script)

---

<div align="center">

**Made with ❤️ by TRL TEAM**

⭐ If you like this project, give it a star!

</div>