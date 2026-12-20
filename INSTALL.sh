#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_PAR="$SCRIPT_DIR/TIMPA_KE_FOLDER_GAME/runtime/media/data/db.bis.en.par"

echo "============================================================================"
echo "  Mod Lokalisasi Bahasa Indonesia - Yakuza Kiwami 3 & Dark Ties (v1.0.0)"
echo "  Milky Brain Localization"
echo "============================================================================"
echo

if [ ! -f "$SRC_PAR" ]; then
  echo "[ERROR] Berkas mod tidak ditemukan di: $SRC_PAR"
  echo "Pastikan Anda sudah mengekstrak seluruh isi arsip .zip terlebih dahulu."
  exit 1
fi

if pgrep -fi "yakuzakiwami3.exe" >/dev/null 2>&1; then
  echo "[PERINGATAN] Game yakuzakiwami3.exe sedang berjalan. Tutup game dulu sebelum lanjut."
  exit 1
fi

GAME_DIR=""
CANDIDATES=(
  "$HOME/.local/share/Steam/steamapps/common/YakuzaKiwami3"
  "$HOME/.steam/steam/steamapps/common/YakuzaKiwami3"
  "$HOME/.var/app/com.valvesoftware.Steam/.local/share/Steam/steamapps/common/YakuzaKiwami3"
)

for base in /mnt/* /run/media/"$USER"/*; do
  [ -d "$base" ] || continue
  CANDIDATES+=(
    "$base/SteamLibrary/steamapps/common/YakuzaKiwami3"
    "$base/steamapps/common/YakuzaKiwami3"
  )
done

for d in "${CANDIDATES[@]}"; do
  if [ -f "$d/runtime/media/data/db.bis.en.par" ]; then
    GAME_DIR="$d"
    break
  fi
done

while [ -z "$GAME_DIR" ] || [ ! -f "$GAME_DIR/runtime/media/data/db.bis.en.par" ]; do
  echo "Folder instalasi Yakuza Kiwami 3 tidak terdeteksi otomatis."
  read -r -p "Masukkan path folder instalasi YakuzaKiwami3: " GAME_DIR
  GAME_DIR="${GAME_DIR%\"}"
  GAME_DIR="${GAME_DIR#\"}"
  if [ ! -f "$GAME_DIR/runtime/media/data/db.bis.en.par" ]; then
    echo "[ERROR] File runtime/media/data/db.bis.en.par tidak ditemukan di: $GAME_DIR"
    GAME_DIR=""
  fi
done

TARGET_PAR="$GAME_DIR/runtime/media/data/db.bis.en.par"
BACKUP_PAR="$GAME_DIR/runtime/media/data/db.bis.en.par.orig.bak"

echo "Folder game ditemukan:"
echo "  $GAME_DIR"
echo
echo "Pilih tindakan:"
echo "  [1] Pasang Mod Bahasa Indonesia (otomatis backup berkas asli)"
echo "  [2] Uninstall / Kembalikan ke Bahasa Inggris Asli (Rollback)"
echo "  [3] Batal"
echo
read -r -p "Pilihan Anda (1/2/3): " CHOICE

case "$CHOICE" in
  1)
    if [ ! -f "$BACKUP_PAR" ]; then
      echo "[1/2] Membuat backup berkas asli ke db.bis.en.par.orig.bak..."
      cp "$TARGET_PAR" "$BACKUP_PAR"
      chmod 644 "$BACKUP_PAR"
    else
      echo "[1/2] Backup asli db.bis.en.par.orig.bak sudah ada (tidak ditimpa)."
    fi
    echo "[2/2] Menyalin berkas mod Bahasa Indonesia..."
    cp "$SRC_PAR" "$TARGET_PAR"
    chmod 644 "$TARGET_PAR"
    echo
    echo "[SELESAI] Mod Bahasa Indonesia v1.0.0 berhasil terpasang."
    echo "Pastikan pengaturan bahasa teks game tetap pada English."
    ;;
  2)
    if [ ! -f "$BACKUP_PAR" ]; then
      echo "[ERROR] Berkas backup db.bis.en.par.orig.bak tidak ditemukan."
      echo "Gunakan fitur 'Verify integrity of game files' di Steam untuk memulihkan berkas asli."
      exit 1
    fi
    cp "$BACKUP_PAR" "$TARGET_PAR"
    chmod 644 "$TARGET_PAR"
    echo
    echo "[SELESAI] Berkas asli Bahasa Inggris berhasil dipulihkan."
    ;;
  *)
    echo "Dibatalkan."
    ;;
esac
