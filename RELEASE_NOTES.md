# NusaCast Studio v1.8.7 Beta

Pembaruan gabungan NusaCast Studio, NusaCast Lite, dan NusaCast Live Android.
Rilis ini menyatukan identitas publisher menjadi **A.M. Digital Media** serta
membawa perbaikan koneksi USB dan preview Android terbaru.

## Versi

- Windows Studio: `1.8.7-beta`
- Android: `1.8.7-beta` (`versionCode 27`)
- Windows Lite: tetap `1.0.0-beta`

## Isi release

- `NusaCast-Studio-v1.8.7-beta-Setup.exe` - installer Windows 10/11 x64.
- `NusaCast-Live-v1.8.7-beta.apk` - APK Android 7.0+ untuk sideload.
- `NusaCast-Lite-Setup.exe` - installer NusaCast Lite, versi tetap.

## Perubahan dari v1.8.6 Beta

### Branding

- Nama publisher pada aplikasi, executable, dan installer diseragamkan menjadi
  **A.M. Digital Media**.
- Dashboard Studio, Lite, aktivasi lisensi, dan admin generator key menggunakan
  identitas publisher yang sama.
- Header NusaCast Live menampilkan `by A.M. Digital Media` dengan warna aksen
  logo, sementara informasi versi dipindahkan ke bagian paling bawah Setelan.

### Android

- Preview kamera lokal dipasang ulang saat pipeline kamera direstart setelah
  koneksi USB/RTMP terputus.
- Preview kembali bergerak setelah reconnect tanpa mengganggu output RTMP.
- Surface preview dipulihkan ketika aplikasi kembali dari minimize.
- Attach preview ganda dicegah untuk mengurangi kedipan dan state OpenGL lama.

### NusaCast Lite

- Nomor versi Lite tetap `1.0.0-beta`.
- Metadata executable dan installer diperbarui ke publisher baru.
- Paket dibangun ulang bersama runtime dashboard dan USB bridge terbaru.

### Windows Studio

- Nomor versi aplikasi dan installer diperbarui ke `1.8.7-beta`.
- Metadata executable dan installer memakai publisher `A.M. Digital Media`.
- Paket dibangun ulang bersama MediaMTX, ADB platform-tools, serta dashboard
  Studio terbaru.

## SHA-256

```text
13108FF64ADDE39608FB1C218FB6794B4170901D3274C2F3EABE16AECA26E779  NusaCast-Studio-v1.8.7-beta-Setup.exe
A0674FEFF5D108995133BAD285F2FA62BA4A2D5A02DD435C9FC8318B6AE89271  NusaCast-Live-v1.8.7-beta.apk
ADBF45EC2F29C429E7DDE1A77229A517C306CCC6B815099D0E989469C8246758  NusaCast-Lite-Setup.exe
```

## Perhatian

Ini adalah prerelease Beta. Installer Windows belum memakai sertifikat
code-signing publik, dan APK Android memakai debug signing key. Tutup NusaCast
versi lama sebelum memasang pembaruan dan lakukan pengujian sebelum produksi
penting.
