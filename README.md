# NusaCast Studio

**NusaCast Studio** adalah paket live-streaming untuk Windows dan Android. Versi Windows berfungsi sebagai server RTMP dan dashboard produksi, sedangkan NusaCast Live dapat menjadi kamera atau sumber layar RTMP, melakukan multi-stream, memindai QR, dan membuka dashboard langsung dari Android.

> Status: **Beta**. Gunakan untuk pengujian terlebih dahulu sebelum produksi penting.

## Unduh

Unduh installer Windows dan APK Android dari halaman [NusaCast Studio v1.8.8 Beta](https://github.com/bobby175/NusaCastStudio/releases/tag/v1.8.8-beta).

| Aplikasi | Versi | File |
| --- | --- | --- |
| NusaCast Studio Windows | `1.8.8-beta` | `NusaCast-Studio-v1.8.8-beta-Setup.exe` |
| NusaCast Live Android | `1.8.8-beta` (`versionCode 28`) | `NusaCast-Live-v1.8.8-beta.apk` |
| NusaCast Lite Windows | `1.0.2-beta` | `NusaCast-Lite-Setup.exe` |

## Pembaruan v1.8.8 Beta

- **Cek Update langsung di aplikasi:** Studio, Lite, dan Android dapat memeriksa pembaruan resmi dari GitHub Releases serta mengunduh & memasang installer/APK langsung.
- **Desain ulang Studio & Lite:** tema Obsidian Broadcast Console (Gelap & Terang) yang lebih profesional dan ringan tanpa efek blur GPU berat.
- **Android Live ditingkatkan:** rotasi portrait/landscape saat live tanpa putus, pengaturan exposure langsung di viewfinder, dan perbaikan crop screen share.

## Fitur utama

### Windows

- Server MediaMTX terintegrasi untuk RTMP, RTSP, HLS, dan WebRTC berlatensi rendah.
- Dashboard native di dalam aplikasi; tidak perlu membuka browser terpisah.
- Preview beberapa stream key dan QR untuk setiap output.
- Recording ke folder yang dapat dipilih sendiri.
- Dua tujuan restream RTMP/RTMPS, pengaturan audio, watermark, bitrate, dan pemantauan kestabilan jaringan.
- Dukungan IP LAN dan Tailscale untuk streaming beda jaringan.
- Kamera HP dapat diteruskan ke OBS Virtual Camera untuk WhatsApp, Zoom, Google Meet, dan aplikasi lain.

### Android

- Kamera depan/belakang dengan preview yang mempertahankan rasio gambar sebelum dan saat live.
- Multi-stream hingga empat tujuan RTMP tersimpan menggunakan satu encoder.
- Pilihan resolusi, FPS, bitrate, portrait/landscape, sumber audio, stereo, dan adaptive bitrate.
- Streaming kamera atau layar Android, auto-reconnect, recording manual, dan auto-record saat live.
- Pengaturan exposure/cahaya serta watermark adaptif yang dapat diaktifkan atau dimatikan.
- Pemindaian QR langsung dari preview kamera: QR RTMP memulai live dan QR HTTP/HTTPS membuka dashboard.
- Dashboard internal mendukung portrait, landscape paksa, fullscreen halaman, serta fullscreen video/WebRTC.
- Peringatan perubahan belum tersimpan dengan pilihan simpan, buang, atau lanjut mengedit.

## Instalasi

### Windows 10/11 64-bit

1. Unduh `NusaCast-Studio-v1.8.8-beta-Setup.exe` dari Releases.
2. Jalankan installer dan pilih folder instalasi.
3. Izinkan NusaCast Studio pada Windows Firewall untuk jaringan yang digunakan.
4. Buka aplikasi, aktifkan server, lalu gunakan alamat RTMP dan output yang tampil pada dashboard.

Karena build Beta belum memakai sertifikat code-signing publik, Windows SmartScreen mungkin menampilkan peringatan. Pastikan file berasal dari repository ini dan cocokkan checksum SHA-256 pada catatan rilis.

### Android 7.0 atau lebih baru

1. Unduh `NusaCast-Live-v1.8.8-beta.apk` dari Releases.
2. Izinkan instalasi aplikasi dari sumber ini pada pengaturan Android, lalu pasang APK.
3. Berikan izin kamera dan mikrofon ketika diminta.
4. Masukkan URL RTMP secara manual atau gunakan tombol Scan QR.

APK Beta saat ini ditandatangani dengan debug key untuk pengujian/sideload dan belum ditujukan untuk Play Store.

## Mulai cepat

Hubungkan PC dan HP ke Wi-Fi/LAN yang sama, kemudian jalankan server pada NusaCast Studio Windows. Contoh alamat untuk PC dengan IP `192.168.1.10`:

```text
rtmp://192.168.1.10:1935/live/hp
```

Pada NusaCast Mobile, masukkan URL tersebut lalu tekan **Mulai Live**. Stream key pada contoh di atas adalah `hp`.

Output yang umum dipakai pada PC server:

```text
RTMP:   rtmp://127.0.0.1:1935/live/hp
RTSP:   rtsp://127.0.0.1:8554/live/hp
HLS:    http://127.0.0.1:8888/live/hp/index.m3u8
WebRTC: http://127.0.0.1:8889/live/hp/
```

Ganti `hp` dengan stream key yang digunakan. Untuk perangkat lain di LAN, ganti `127.0.0.1` dengan IP PC yang ditampilkan aplikasi.

## OBS Studio

Untuk menerima RTMP, tambahkan **Media Source**, nonaktifkan **Local File**, lalu masukkan:

```text
rtmp://127.0.0.1:1935/live/hp
```

Untuk WebRTC, tambahkan **Browser Source** dan gunakan:

```text
http://127.0.0.1:8889/live/hp/?controls=false&muted=false&autoplay=true&playsInline=true
```

Jika WebRTC dibuka dari perangkat lain, gunakan IP LAN PC dan pastikan port WebRTC diizinkan firewall.

## Tailscale

1. Pasang dan login Tailscale pada PC server serta perangkat pengirim.
2. Pastikan keduanya berada pada tailnet yang sama.
3. Pilih/gunakan alamat `100.x.x.x` yang ditampilkan NusaCast Studio.
4. Izinkan koneksi masuk TCP `1935` pada Windows Firewall bila diperlukan.

Contoh:

```text
rtmp://100.80.10.20:1935/live/hp
```

## Port jaringan

| Port | Protokol | Fungsi |
| --- | --- | --- |
| `3000/TCP` | HTTP | Dashboard Windows |
| `1935/TCP` | RTMP | Publish/play stream |
| `8554/TCP/UDP` | RTSP | Output RTSP |
| `8888/TCP` | HTTP | Output HLS |
| `8889/TCP` | HTTP | WebRTC signaling/preview |
| `8189/UDP` | WebRTC/ICE | Media WebRTC |

## Pemecahan masalah singkat

- **Stream tidak masuk:** pastikan IP dan stream key benar, server aktif, serta port `1935/TCP` tidak diblokir firewall.
- **WebRTC tidak tampil dari perangkat lain:** gunakan IP LAN, bukan `127.0.0.1`, dan izinkan `8889/TCP` serta `8189/UDP`.
- **Gambar di OBS belum mengikuti orientasi:** hentikan live, pilih portrait/landscape yang benar di aplikasi, lalu mulai live kembali agar encoder membuat sesi baru.
- **Android gagal memasang update:** hapus build lama jika signature-nya berbeda, lalu pasang APK Beta terbaru.
- **Tailscale tidak tersambung:** pastikan kedua perangkat online pada tailnet yang sama dan aturan ACL mengizinkan koneksi.

## Integritas file v1.8.8 Beta

```text
5DED1F10259AF4B5C10D20939A4CB2C548C206E65F22D6714E2E0C2CBD20B5E0  NusaCast-Studio-v1.8.8-beta-Setup.exe
21C9771BE44D7EEB6BDEE0B10E78609A8E9D96998CE081AD0FA5C0E18D8B0FC2  NusaCast-Live-v1.8.8-beta.apk
BEE7E1038B0D620605F5C680DE5B2B97BE7B88A3AC60AB7995E1DA5ACEBBC02F  NusaCast-Lite-Setup.exe
```

Verifikasi di PowerShell:

```powershell
Get-FileHash .\NusaCast-Studio-v1.8.8-beta-Setup.exe -Algorithm SHA256
Get-FileHash .\NusaCast-Live-v1.8.8-beta.apk -Algorithm SHA256
Get-FileHash .\NusaCast-Lite-Setup.exe -Algorithm SHA256
```

## Catatan Beta dan keamanan

- Jangan membuka port server langsung ke internet tanpa firewall, autentikasi, atau jaringan privat seperti Tailscale.
- Mode lokal saat ini ditujukan untuk jaringan tepercaya.
- Cadangkan recording penting dan uji kestabilan sebelum acara produksi.
- Laporkan masalah melalui halaman [Issues](https://github.com/bobby175/NusaCastStudio/issues).

---

**NusaCast Studio - BETA by A.M. Digital Media**

Instagram: [@bub.by__](https://www.instagram.com/bub.by__/)
