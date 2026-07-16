# NusaCast Studio

**NusaCast Studio** adalah paket live-streaming untuk Windows dan Android. Versi Windows berfungsi sebagai server RTMP dan dashboard produksi, sedangkan NusaCast Mobile dapat menjadi kamera RTMP, berbagi layar, memindai QR, atau menjalankan server langsung dari perangkat Android.

> Status: **Beta**. Gunakan untuk pengujian terlebih dahulu sebelum produksi penting.

## Unduh

Unduh installer Windows dan APK Android dari halaman [NusaCast Studio Beta 1](https://github.com/bobby175/NusaCastStudio/releases/tag/v1.8.0-beta.1).

| Aplikasi | Versi Beta | File |
| --- | --- | --- |
| NusaCast Studio Windows | `1.8.0-beta.1` | `NusaCast-Studio-Beta-Setup.exe` |
| NusaCast Mobile Android | `3.10.0-beta.1` | `nusacast-mobile-v3.10-beta1-debug.apk` |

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

- Kamera depan/belakang dengan pilihan resolusi, FPS, bitrate, portrait, dan landscape.
- Streaming kamera atau layar Android ke URL RTMP.
- Auto-record saat live, pengaturan exposure/cahaya, serta watermark yang dapat diaktifkan atau dimatikan.
- Pemindai QR dengan area fokus dan dukungan membaca QR dari galeri.
- QR berisi URL RTMP dapat langsung digunakan untuk live; QR dashboard dapat langsung dibuka.
- Mode server berbasis Node Media Server beserta dashboard lokal.
- Pengaturan tersimpan otomatis.

## Instalasi

### Windows 10/11 64-bit

1. Unduh `NusaCast-Studio-Beta-Setup.exe` dari Releases.
2. Jalankan installer dan pilih folder instalasi.
3. Izinkan NusaCast Studio pada Windows Firewall untuk jaringan yang digunakan.
4. Buka aplikasi, aktifkan server, lalu gunakan alamat RTMP dan output yang tampil pada dashboard.

Karena build Beta belum memakai sertifikat code-signing publik, Windows SmartScreen mungkin menampilkan peringatan. Pastikan file berasal dari repository ini dan cocokkan checksum SHA-256 pada catatan rilis.

### Android 6.0 atau lebih baru

1. Unduh `nusacast-mobile-v3.10-beta1-debug.apk` dari Releases.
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
| `8000/TCP` | HTTP | Dashboard pada mode server Android |

## Pemecahan masalah singkat

- **Stream tidak masuk:** pastikan IP dan stream key benar, server aktif, serta port `1935/TCP` tidak diblokir firewall.
- **WebRTC tidak tampil dari perangkat lain:** gunakan IP LAN, bukan `127.0.0.1`, dan izinkan `8889/TCP` serta `8189/UDP`.
- **Gambar di OBS belum mengikuti orientasi:** hentikan live, pilih portrait/landscape yang benar di aplikasi, lalu mulai live kembali agar encoder membuat sesi baru.
- **Android gagal memasang update:** hapus build lama jika signature-nya berbeda, lalu pasang APK Beta terbaru.
- **Tailscale tidak tersambung:** pastikan kedua perangkat online pada tailnet yang sama dan aturan ACL mengizinkan koneksi.

## Integritas file Beta 1

```text
45A4188B918BEE49A23B0F6801E9D60A3A4089240B834D4FBD69B872E8FB6BB4  NusaCast-Studio-Beta-Setup.exe
1B5383CF6A32EDC4EFB6CCF0CD18CE73DDB16C381729744B264AA16AD189DB06  nusacast-mobile-v3.10-beta1-debug.apk
```

Verifikasi di PowerShell:

```powershell
Get-FileHash .\NusaCast-Studio-Beta-Setup.exe -Algorithm SHA256
Get-FileHash .\nusacast-mobile-v3.10-beta1-debug.apk -Algorithm SHA256
```

## Catatan Beta dan keamanan

- Jangan membuka port server langsung ke internet tanpa firewall, autentikasi, atau jaringan privat seperti Tailscale.
- Mode lokal saat ini ditujukan untuk jaringan tepercaya.
- Cadangkan recording penting dan uji kestabilan sebelum acara produksi.
- Laporkan masalah melalui halaman [Issues](https://github.com/bobby175/NusaCastStudio/issues).

---

**NusaCast Studio — BETA by Buby**  
Instagram: [@bub.by__](https://www.instagram.com/bub.by__/)
