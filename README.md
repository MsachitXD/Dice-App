<div align="center">

<img src="https://github.com/user-attachments/assets/ad6c10bd-4492-43a0-a428-d623563335c5" width="140" alt="Dicey App Icon" style="border-radius: 30px;">

# Dicey

**A neon-styled dice roller built with SwiftUI**

![Swift](https://img.shields.io/badge/Swift-5.9-F05138?style=for-the-badge&logo=swift&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-17.0+-000000?style=for-the-badge&logo=apple&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-15+-147EFB?style=for-the-badge&logo=xcode&logoColor=white)
![SwiftUI](https://img.shields.io/badge/SwiftUI-Framework-0071E3?style=for-the-badge&logo=swift&logoColor=white)
![License](https://img.shields.io/badge/License-Portfolio-lightgrey?style=for-the-badge)

</div>

---

## 🎲 About

Dicey is a fully offline neon dice roller for iOS. Built with **SwiftUI** and **MVVM architecture**, it features a slot-machine roll animation, shake-to-roll, tap-to-lock, roll history, stats, and a glowing neon UI throughout.

> Shake your phone to roll. Tap a die to lock it. Hit all sixes for confetti. 🎊

---

## 📱 Screenshots

<div align="center">

| Home | Dice Screen | Stats |
|------|-------------|-------|
| _add screenshot_ | _add screenshot_ | _add screenshot_ |

| History | Settings | Launch |
|---------|----------|--------|
| _add screenshot_ | _add screenshot_ | _add screenshot_ |

</div>

---

## ✨ Features

### 🎯 Core
- **1–6 dice** — pick how many to roll
- **Shake to roll** — accelerometer-powered
- **Tap to lock** — keep a die while re-rolling the rest
- **Slot machine animation** — staged landing per die
- Fully **offline** — no internet needed

### 📊 Stats & History
- 🔢 **Total Rolls** — lifetime count
- ⭐ **Lucky Number** — your most rolled face
- ⬆️ **Highest Total** — best single roll sum
- 🔥 **Best Streak** — consecutive all-sixes
- 📜 **Roll History** — last 50 rolls, swipe to delete
- 📊 **Number Frequency** — bar chart for each face

### 🎨 Design & Experience
- 🌙 **Full dark neon UI** — black + 6 neon accent colors
- ✨ **Floating dice background** on home screen
- 🎊 **Confetti + banner** when you hit all sixes
- 🔊 **Sound effects** — tick, roll and land sounds
- 📳 **Haptic feedback** on every interaction
- 🟩 **NeonGrid** decorative background on every screen
- 🚀 **Animated launch screen** with spark particles

---

## 🛠️ Tech Stack

| Technology | Usage |
|------------|-------|
| **SwiftUI** | Declarative UI framework |
| **CoreMotion** | Shake detection via accelerometer |
| **AudioToolbox** | System sound effects |
| **UserDefaults + JSON** | Roll history persistence |
| **AppStorage** | Settings toggles |
| **MVVM Architecture** | Clean, observable state |

---

## 📋 Requirements

| Requirement | Version |
|-------------|---------|
| iOS | 17.0+ |
| Xcode | 15.0+ |
| Swift | 5.9+ |
| Device | iPhone (Portrait) |

---

## 🚀 Getting Started

```bash
# Clone the repository
git clone https://github.com/MsachitXD/Dice-App.git

# Open in Xcode
cd Dice-App
open "Dice App.xcodeproj"
```

Then press **⌘ + R** to build and run on your device.

> ⚠️ Shake to roll only works on a **real iPhone** — use Hardware → Shake in Simulator.

### No dependencies needed!
Pure Apple frameworks only — no CocoaPods, SPM packages or third-party libraries.

---

## 🗂️ Project Structure

```
Dice App/
│
├── 📁 Models/
│   ├── DiceModel.swift              # Die struct, pip layouts, Color.neons
│   └── RollEntry.swift              # Roll history entry (Codable)
│
├── 📁 ViewModels/
│   ├── DiceScreenViewModel.swift    # Slot machine roll, lock logic
│   ├── HomeViewModel.swift          # Dice count selection
│   └── RollHistoryStore.swift       # Shared store + stats computed props
│
├── 📁 Settings/
│   └── SettingsStore.swift          # AppStorage — sound, haptics, confetti
│
├── 📁 Views/
│   ├── HomeView.swift               # Root screen + NavigationStack routing
│   ├── DiceScreen.swift             # Main roll screen
│   ├── RollHistoryView.swift        # History list with swipe-to-delete
│   ├── StatsView.swift              # Stat cards + frequency bar chart
│   ├── SettingsView.swift           # Feedback toggles + about
│   ├── LaunchScreen.swift           # Animated launch with spark particles
│   ├── DiceView.swift               # Single die with pip layout + lock overlay
│   ├── BackButton.swift             # Animated back button
│   ├── NeonGrid.swift               # Decorative cyan grid background
│   ├── ShakeHint.swift              # Pulsing "Shake to roll" hint
│   └── ConfettiOverlay.swift        # All-sixes confetti burst
│
└── ShakeDetector.swift              # CMMotionManager accelerometer wrapper
```

---

## 🎲 How It Works

```
1. 🏠  Open app          →  Pick 1–6 dice on home screen
2. 📳  Shake phone       →  All unlocked dice roll (slot machine style)
3. 🔒  Tap a die         →  Lock it — stays on next shake
4. 🎊  All sixes         →  Confetti explosion + banner!
5. 📊  Check Stats       →  Lucky number, streaks, frequency chart
6. 🕐  Check History     →  Last 50 rolls, swipe to delete
```

---

## 👨‍💻 Developer

<div align="center">

**Sachit Mittal**

iOS Developer passionate about building beautiful, polished apps with SwiftUI.

[![GitHub](https://img.shields.io/badge/GitHub-MsachitXD-181717?style=for-the-badge&logo=github)](https://github.com/MsachitXD)
[![Portfolio](https://img.shields.io/badge/Portfolio-Visit-0071E3?style=for-the-badge&logo=safari&logoColor=white)](https://sachitmittal.sachitdev.workers.dev)

</div>

---

## 📄 License

```
Copyright © 2026 Sachit Mittal
This project is built for portfolio and learning purposes.
All rights reserved.
```

---

<div align="center">

Made with ❤️ and SwiftUI · Jodhpur, India 🇮🇳

⭐ Star this repo if you like it!

</div>
