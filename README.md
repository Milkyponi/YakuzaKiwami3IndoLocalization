![Yakuza Kiwami 3 & Dark Ties Indonesian Localization Banner](banner.png)

# Yakuza Kiwami 3 & Dark Ties — Mod Lokalisasi Bahasa Indonesia

[![Version](https://img.shields.io/badge/version-v1.0.1-crimson?style=for-the-badge)](https://github.com/Milkyponi/YakuzaKiwami3IndoLocalization/releases/latest)
[![Coverage](https://img.shields.io/badge/dialogue_coverage-100%25_(39.612_strings)-2ea44f?style=for-the-badge)](#cakupan-lokalisasi)
[![UI Policy](https://img.shields.io/badge/UI_%2F_HUD-English_Original-1f6feb?style=for-the-badge)](#kebijakan-bahasa)
[![Platform](https://img.shields.io/badge/PC-Windows_%7C_Linux_(Proton)-555555?style=for-the-badge)](#cara-pemasangan)
[![Donate via Trakteer](https://img.shields.io/badge/Dukung_via-Trakteer-be1e2d?style=for-the-badge&logo=ko-fi&logoColor=white)](https://trakteer.id/milkyponi)

Mod lokalisasi Bahasa Indonesia untuk ***Yakuza Kiwami 3 & Dark Ties*** (PC / Steam BuildID `22369130`, Dragon Engine). Menggunakan metode **Direct `db.bis.en.par` Replacement** tanpa membutuhkan mod loader pihak ketiga (tanpa SRMM/Parless, langsung aktif pada bahasa teks *English*).

---

## Cakupan Lokalisasi

Seluruh **6 batch** (`44.094` sel teraudit → **`39.612` string aktif berubah** lintas `66` tabel biner ARMP v2; `4.482` entri dipertahankan asli sebagai label UI, nama proper noun, lirik karaoke, dan soal pelajaran Inggris) telah melewati audit struktural, penyelarasan konsistensi lintas karakter, verifikasi decode biner, dan uji jalan in-game.

| Cakupan | Isi Utama | Status |
| :--- | :--- | :--- |
| **Cutscene & Voiced Events** | Seluruh cutscene cerita utama *Yakuza Kiwami 3* & *Dark Ties* (`auth.bin`, `sound_auth.bin`) | 100% |
| **Dialog Cerita & Morning Glory** | Dialog cerita utama, kehidupan panti asuhan Morning Glory, Ladies/LDS (`talk.bin`) | 100% |
| **Substories, Pilihan & Ambient** | Substories, side content, pilihan dialog (`talk_select`), dan bubble percakapan warga (`talk_popup`) | 100% |
| **Quest, Bounty, Profil & Mail** | Deskripsi misi, Bounty, Kanda Good Deed, Aloha Links, bio profil karakter, dan pesan mail | 100% |
| **Manual, Tutorial, Tips & Deskripsi Item** | Manual permainan, tutorial, loading tips, pesan sistem, dan deskripsi efek item/senjata/skill | 100% |
| **Minigame & Kuis Morning Glory** | Dialog NPC Mahjong, Poker, Baccarat, Roulette, Shogi, Hanafuda, Oicho-kabu, Billiard, Sewing, Bug Catching, Fishing, Batting Center, dan kuis/PR anak-anak Morning Glory | 100% |

---

## Kebijakan Bahasa

- **English UI / Indonesian Dialogue**: Menu utama, Pause Menu, opsi pengaturan, HUD, tombol kontrol, nama item/senjata/skill, nama karakter, nama lokasi, judul chapter, dan lirik karaoke romaji tetap dipertahankan dalam **Bahasa Inggris / original** agar selaras dengan panduan build & wiki komunitas.
- **Istilah Khas Yakuza & Honorifik**: Honorifik Jepang (`-san`, `-chan`, `-kun`, `-sama`, `Aniki`, `Oyabun`, `Kyodai`, `Sensei`, `Senpai`) serta nama faksi/gelar ikonik (`Tojo Clan`, `Ryudo Family`, `Morning Glory`, `Patriarch`, `Chairman`) dipertahankan utuh tanpa terjemahan harfiah.
- **Konsistensi Persona Karakter**: Gaya bicara disesuaikan tiap tokoh lintas cutscene dan dialog (Kiryu lugas & kebapakan ke anak panti, Haruka & anak-anak Morning Glory hangat dengan sapaan `Paman Kaz`, Rikiya akrab dengan `Aniki`/`Oyabun`, Majima eksentrik dengan `Kiryu-chan`, Mine dingin-formal di publik vs tajam ke Kanda).
- **Kuis Pelajaran Bahasa Inggris**: Instruksi dan penjelasan soal diterjemahkan ke Bahasa Indonesia sementara kata/kalimat target Bahasa Inggris pada soal ejaan dan grammar dipertahankan agar kunci jawaban tetap akurat.

---

## Unduh

Unduh paket rilis terbaru (`Yakuza_Kiwami_3_Indonesian_Translation_v1.0.1.zip`) melalui halaman **[GitHub Releases](https://github.com/Milkyponi/YakuzaKiwami3IndoLocalization/releases/latest)**, atau pasang 1-klik langsung lewat aplikasi desktop **KY-Mod Catalog**.

---

## Cara Pemasangan

> **Penting:** Pastikan game tidak sedang berjalan saat memasang atau menghapus mod.

### Opsi 1 — Otomatis (Disarankan)

- **Windows**: Ekstrak seluruh isi arsip `.zip`, lalu klik dua kali **`INSTALL.bat`** dan pilih **`[1]`**. Skrip akan otomatis mendeteksi folder game, mencadangkan `db.bis.en.par` asli ke `db.bis.en.par.orig.bak`, dan memasang berkas mod.
- **Linux / Steam Deck**: Ekstrak arsip `.zip`, buka terminal di folder ekstrak, lalu jalankan:
  ```bash
  chmod +x INSTALL.sh && ./INSTALL.sh
  ```
  Pilih **`[1]`** untuk memasang mod dengan backup otomatis.

### Opsi 2 — Manual (Drop-In)

1. Buka folder instalasi game (`YakuzaKiwami3/`).
2. Cadangkan berkas asli `runtime/media/data/db.bis.en.par` (salin menjadi `db.bis.en.par.orig.bak`).
3. Salin isi folder `TIMPA_KE_FOLDER_GAME/` dari arsip rilis ke folder utama `YakuzaKiwami3/`, lalu timpa (*Replace*) berkas yang diminta.
4. Jalankan game dengan pengaturan bahasa teks tetap pada **English**.

### Cara Uninstall / Rollback

- Jalankan ulang `INSTALL.bat` (Windows) atau `./INSTALL.sh` (Linux) lalu pilih **`[2]`**, **atau**
- Ganti nama `runtime/media/data/db.bis.en.par.orig.bak` kembali menjadi `db.bis.en.par`, **atau**
- Gunakan fitur **Verify integrity of game files** di Steam.

---

## Verifikasi Berkas (`v1.0.1`)

- **Target Vanilla**: `runtime/media/data/db.bis.en.par` (Steam BuildID `22369130`, SHA-256 `b6005cc680ed786815d9182adcdf0b1dff93bd171759f70fe2fdf37e6f4e1981`)
- **Mod Build `v1.0.1`**: `runtime/media/data/db.bis.en.par` (`13.062.144` bytes, SHA-256 `6c6725777c2e9cd9a2c97cd9e10506fd8a6beea91579aa61f221c8772d1017bc`)

### Riwayat Pembaruan
- **`v1.0.1`**: Perbaikan pemenggalan baris (*2D frame-bounds reflow*) pada `1.437` sel lintas `12` tabel non-auto-wrap (`auth.bin`, 31 subtable cinema `sound_auth.bin`, `pause_profile.bin`, `pause_mail.bin`, `complete_flavor_text.bin`, `talk_popup`, dsb.) agar subtitle cutscene dan panel teks tidak menembus tepi frame layar.
- **`v1.0.0`**: Rilis penuh 100% seluruh 6 batch (`39.612` string aktif berubah lintas `66` tabel ARMP v2, English UI original, global QA sweep).

---

## ☕ Dukung Proyek Ini (Donate)

Proyek lokalisasi ini dibuat secara mandiri dan dibagikan gratis untuk komunitas gamer Indonesia. Jika Anda ingin mendukung pengembangan pembaruan dan proyek lokalisasi game berikutnya, dukungan dapat dikirimkan melalui Trakteer:

[![Dukung di Trakteer](https://img.shields.io/badge/Trakteer-Dukung_Milky_Poni-be1e2d?style=for-the-badge&logo=ko-fi&logoColor=white)](https://trakteer.id/milkyponi)

👉 **https://trakteer.id/milkyponi**
