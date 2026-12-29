# NusaCast Studio v1.8.8 Beta

Pembaruan besar untuk **NusaCast Studio**, **NusaCast Lite**, dan **NusaCast Live Android** oleh **A.M. Digital Media**.
Rilis ini menghadirkan desain ulang konsol broadcast yang lebih profesional & ringan, fitur **Cek Update** langsung dari dalam aplikasi (Desktop & Android), serta peningkatan kamera dan screen share Android.

## Versi

- Windows Studio: `1.8.8-beta`
- Android: `1.8.8-beta` (`versionCode 28`)
- Windows Lite: `1.0.2-beta`

## Isi release

- `NusaCast-Studio-v1.8.8-beta-Setup.exe` - installer Windows 10/11 x64.
- `NusaCast-Live-v1.8.8-beta.apk` - APK Android 7.0+ untuk sideload.
- `NusaCast-Lite-Setup.exe` - installer NusaCast Lite Windows 10/11 x64 (`1.0.2-beta`).

## Perubahan dari v1.8.7 Beta

### Cek Update Terintegrasi (Desktop & Android)

- **NusaCast Studio & Lite**: tombol **Update** di header dengan pengecekan latar belakang senyap, tampilan perbandingan versi, ringkasan catatan rilis, serta unduhan & jalankan installer langsung dari dalam aplikasi desktop.
- **NusaCast Live Android**: fitur **Cek Update** di Setelan dengan indikator titik halus saat update tersedia, pengunduh APK dengan progress bar, dan peluncuran installer Android otomatis lewat `FileProvider`.

### Redesign NusaCast Studio & Lite (Profesional & Ringan)

- Tampilan dirombak ke tema **Obsidian Broadcast Console** (Mode Gelap & Mode Terang bersih) yang rapi dan seragam antara Studio, Lite, dan layar aktivasi lisensi.
- Efek blur GPU berat (`backdrop-filter`, glow blur besar, animasi idle berulang) serta request font eksternal dihapus sehingga aplikasi terbuka instan di jaringan LAN/offline dan hemat CPU/GPU.
- Panel **RTMP & QR Output** Studio kini memakai tab `Ingest | Output`, dan **Studio Tools** dilengkapi filter kategori (`Semua | Recording | Restream | Webcam | Android`).

### Android (NusaCast Live)

- Tampilan viewfinder & HUD diperbarui agar lebih modern, bersih, dan tidak menutupi preview kamera.
- Mendukung perpindahan orientasi **Portrait <-> Landscape langsung saat live** tanpa menghentikan stream (termasuk rotasi watermark dan tata letak HUD).
- Kontrol **Exposure kamera langsung di layar** seperti kamera bawaan ponsel.
- Perbaikan **Crop Berbagi Layar (Screen Share)** agar koordinat cropping dan tampilan overlay bekerja akurat pada output RTMP.

## SHA-256

```text
5DED1F10259AF4B5C10D20939A4CB2C548C206E65F22D6714E2E0C2CBD20B5E0  NusaCast-Studio-v1.8.8-beta-Setup.exe
21C9771BE44D7EEB6BDEE0B10E78609A8E9D96998CE081AD0FA5C0E18D8B0FC2  NusaCast-Live-v1.8.8-beta.apk
BEE7E1038B0D620605F5C680DE5B2B97BE7B88A3AC60AB7995E1DA5ACEBBC02F  NusaCast-Lite-Setup.exe
```

## Perhatian

Ini adalah prerelease Beta. Installer Windows belum memakai sertifikat code-signing publik, dan APK Android memakai debug signing key. Tutup NusaCast versi lama sebelum memasang pembaruan dan lakukan pengujian sebelum produksi penting.
