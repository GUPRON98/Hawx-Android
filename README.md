# ✈️ Tom Clancy's H.A.W.X — Native Android Port + In-Game Cheat Engine

[![Download APK](https://img.shields.io/badge/DOWNLOAD-Hawx.apk-brightgreen.svg?style=for-the-badge&logo=android)](https://github.com/GUPRON98/Hawx-Android/releases/download/v1.0.0/Hawx.apk)
[![Platform](https://img.shields.io/badge/Platform-Android%205.0%2B-blue.svg?style=for-the-badge&logo=android)](https://github.com/GUPRON98/Hawx-Android)
[![Resolution](https://img.shields.io/badge/Resolution-480x800%20WVGA%20Touch-orange.svg?style=for-the-badge)](https://github.com/GUPRON98/Hawx-Android)
[![Genre](https://img.shields.io/badge/Genre-Air%20Combat%20Shooter-red.svg?style=for-the-badge)](https://github.com/GUPRON98/Hawx-Android)

> **Portingan native Android** dari game tempur udara legendaris Gameloft: **Tom Clancy's H.A.W.X (Sony Ericsson X1i Touch Edition, WVGA 480x800)**. Dilengkapi kontrol sentuh langsung (*direct screen touch*), dukungan keyboard/gamepad, optimasi renderer `drawRGB` zero-allocation, audio MIDI/WAV/AMR, tombol HUD **⚡ CHEAT** & **⚙ OPSI**, serta penyimpanan RMS native Android.

---

## 📥 Unduh APK

- **GitHub Releases**: [Hawx.apk (v1.0.0)](https://github.com/GUPRON98/Hawx-Android/releases/download/v1.0.0/Hawx.apk)
- **File Repo**: `Hawx.apk`

---

## ✈️ Fitur Utama

- 🎯 **Direct Screen Touch (480×800 Native)**:
  - Kontrol sentuh penuh 1:1 untuk menu dan pertempuran udara, serta dukungan penuh hardware keyboard / gamepad (`WASD` / `D-Pad`, `Space`/`Enter`, `Q`/`E`).
- ⚡ **Menu Cheat H.A.W.X (Tombol `⚡ CHEAT` di Kiri Atas)**:
  - 🛡️ **God Mode / Kebal** (Invincibility ON/OFF)
  - 🚀 **Upgrade Senjata (+1 Level)**
  - 🔥 **Full Special / Overdrive (100%)**
  - ⚡ **Turbo Speed 5x** (ON/OFF)
  - 🔓 **Buka Semua Misi (Unlock All 9 Missions)**
  - 🏆 **Menang Misi Instan (Win Mission)**
  - 📊 **Tampilkan FPS HUD** (ON/OFF)
- ⚙️ **Menu Pengaturan (Tombol `⚙ OPSI` di Kanan Atas)**:
  - 📐 Mode Tampilan: Layar Penuh (Stretch) / Aspek Asli (480×800)
  - 🔊 Toggle Mute / Unmute Audio
  - ↩️/↪️ Softkey Kiri & Kanan
- 🚀 **Optimasi Performa & Audio**:
  - Zero-allocation reusable `Bitmap` untuk 2× scaler `drawRGB` (mulus tanpa GC stutter).
  - Dukungan multi-format audio (`audio/midi`, `audio/x-wav`, `audio/amr`) dan pause/resume otomatis.
- 💾 **RMS Save Persistence Native**:
  - Progres misi dan pengaturan game tersimpan otomatis di penyimpanan internal Android.

---

## 🛠️ Build & Kompilasi Mandiri (Termux)

```bash
cd Hawx-Android
./build_apk.sh
```
