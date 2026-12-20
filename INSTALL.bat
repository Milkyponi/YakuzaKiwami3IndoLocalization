@echo off
setlocal EnableDelayedExpansion
title Installer Mod Bahasa Indonesia - Yakuza Kiwami 3 ^& Dark Ties v1.0.0

echo ============================================================================
echo   Mod Lokalisasi Bahasa Indonesia - Yakuza Kiwami 3 ^& Dark Ties (v1.0.0)
echo   Milky Brain Localization
echo ============================================================================
echo.

set "SRC_PAR=%~dp0TIMPA_KE_FOLDER_GAME\runtime\media\data\db.bis.en.par"
if not exist "%SRC_PAR%" (
    echo [ERROR] Berkas mod tidak ditemukan di:
    echo         "%SRC_PAR%"
    echo Pastikan Anda sudah mengekstrak seluruh isi arsip .zip sebelum menjalankan skrip ini.
    pause
    exit /b 1
)

tasklist /FI "IMAGENAME eq yakuzakiwami3.exe" 2>NUL | find /I /N "yakuzakiwami3.exe">NUL
if "%ERRORLEVEL%"=="0" (
    echo [PERINGATAN] Game yakuzakiwami3.exe sedang berjalan.
    echo Tutup game terlebih dahulu sebelum memasang atau menghapus mod.
    pause
    exit /b 1
)

set "GAME_DIR="
for %%D in (
    "C:\Program Files (x86)\Steam\steamapps\common\YakuzaKiwami3"
    "C:\Program Files\Steam\steamapps\common\YakuzaKiwami3"
    "D:\SteamLibrary\steamapps\common\YakuzaKiwami3"
    "E:\SteamLibrary\steamapps\common\YakuzaKiwami3"
    "F:\SteamLibrary\steamapps\common\YakuzaKiwami3"
    "G:\SteamLibrary\steamapps\common\YakuzaKiwami3"
) do (
    if exist "%%~D\runtime\media\data\db.bis.en.par" (
        set "GAME_DIR=%%~D"
        goto :found_game
    )
)

:ask_dir
echo Folder instalasi Yakuza Kiwami 3 tidak terdeteksi otomatis.
echo Contoh path: D:\SteamLibrary\steamapps\common\YakuzaKiwami3
set /p "GAME_DIR=Masukkan path folder instalasi YakuzaKiwami3: "
set "GAME_DIR=%GAME_DIR:"=%"
if not exist "%GAME_DIR%\runtime\media\data\db.bis.en.par" (
    echo [ERROR] File runtime\media\data\db.bis.en.par tidak ditemukan di folder tersebut.
    echo.
    goto :ask_dir
)

:found_game
set "TARGET_DIR=%GAME_DIR%\runtime\media\data"
set "TARGET_PAR=%TARGET_DIR%\db.bis.en.par"
set "BACKUP_PAR=%TARGET_DIR%\db.bis.en.par.orig.bak"

echo Folder game ditemukan:
echo   %GAME_DIR%
echo.
echo Pilih tindakan:
echo   [1] Pasang Mod Bahasa Indonesia (otomatis backup berkas asli)
echo   [2] Uninstall / Kembalikan ke Bahasa Inggris Asli (Rollback)
echo   [3] Batal
echo.
set /p "CHOICE=Pilihan Anda (1/2/3): "

if "%CHOICE%"=="1" goto :do_install
if "%CHOICE%"=="2" goto :do_uninstall
echo Dibatalkan.
pause
exit /b 0

:do_install
if not exist "%BACKUP_PAR%" (
    echo [1/2] Membuat backup berkas asli ke db.bis.en.par.orig.bak...
    copy /Y "%TARGET_PAR%" "%BACKUP_PAR%" >NUL
    if errorlevel 1 (
        echo [ERROR] Gagal membuat backup. Pastikan folder game tidak read-only.
        pause
        exit /b 1
    )
) else (
    echo [1/2] Backup asli db.bis.en.par.orig.bak sudah ada ^(tidak ditimpa^).
)

echo [2/2] Menyalin berkas mod Bahasa Indonesia...
copy /Y "%SRC_PAR%" "%TARGET_PAR%" >NUL
if errorlevel 1 (
    echo [ERROR] Gagal menyalin berkas mod.
    pause
    exit /b 1
)

echo.
echo [SELESAI] Mod Bahasa Indonesia v1.0.0 berhasil terpasang!
echo Pastikan pengaturan bahasa teks game tetap pada English.
pause
exit /b 0

:do_uninstall
if not exist "%BACKUP_PAR%" (
    echo [ERROR] Berkas backup db.bis.en.par.orig.bak tidak ditemukan.
    echo Gunakan fitur "Verify integrity of game files" di Steam untuk memulihkan berkas asli.
    pause
    exit /b 1
)
copy /Y "%BACKUP_PAR%" "%TARGET_PAR%" >NUL
if errorlevel 1 (
    echo [ERROR] Gagal memulihkan berkas asli.
    pause
    exit /b 1
)
echo.
echo [SELESAI] Berkas asli Bahasa Inggris berhasil dipulihkan.
pause
exit /b 0
