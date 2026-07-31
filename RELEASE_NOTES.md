# NusaCast Studio v1.8.5 Beta

Pembaruan gabungan untuk NusaCast Studio Windows dan NusaCast Live Android.
Rilis ini menggantikan `v1.8.1-beta` yang sebelumnya dipublikasikan di GitHub.

## Versi

- Windows: `1.8.5-beta`
- Android: `1.8.5-beta` (`versionCode 25`)

## Isi rilis

- `NusaCast-Studio-v1.8.5-beta-Setup.exe` - installer Windows 10/11 x64.
- `NusaCast-Live-v1.8.5-beta.apk` - APK Android 7.0+ untuk pengujian/sideload.

## Perubahan dari v1.8.4 Beta

### Android

- Setelan sekarang menggunakan draf dan tidak lagi tersimpan diam-diam.
- Saat keluar dengan perubahan, tersedia pilihan **Simpan**, **Buang**, atau
  **Tetap edit**.
- Setelah tombol **Simpan** ditekan, dialog perubahan tidak muncul kembali.
- Exposure kamera dipulihkan ketika perubahan dibuang.
- Konfirmasi hapus tujuan RTMP memiliki tampilan baru, menampilkan nama tujuan,
  dan menjelaskan bahwa penghapusan diterapkan saat setelan disimpan.

### Windows

- Sinkronisasi audio screen share diperketat agar suara tidak tertinggal dari
  video WebRTC.
- Prebuffer audio diturunkan ke sekitar 90 ms dan batas jitter RTSP ke 50 ms.
- Antrean audio dibatasi agar delay tidak terus bertambah saat sesi berjalan.

## Perubahan kumulatif sejak v1.8.1 Beta

- Screen share Android mendukung audio internal pada Android 10+ dan pilihan
  stereo.
- Orientasi output screen share mengikuti landscape sumber sehingga gambar
  tidak mengecil di dalam kanvas portrait.
- Hasil scan QR RTMP otomatis disimpan sebagai tujuan dan link default lama
  dihapus.
- Orientasi otomatis kamera dan screen share diperbaiki agar output encoder
  mengikuti pilihan pengguna.
- Dashboard Windows menampilkan pilihan thumbnail stream online untuk memilih
  preview utama.
- Pemutaran audio terpisah berlatensi rendah ditambahkan untuk preview WebRTC,
  termasuk dukungan saat jendela tidak fullscreen atau diminimalkan.
- Playback background dan kestabilan preview non-fullscreen diperbaiki.
- Status lisensi, branding Bubby creatif media, dan tampilan aktivasi diperjelas.

## SHA-256

```text
743AD7F66176C533F30B677DDA508F489CA579937AB20B07AFF1F730F21CAF84  NusaCast-Studio-v1.8.5-beta-Setup.exe
50A54A817CF9787C7028B24D2607BEBCFB4CFE470AE96CBC59EC7E07C3D830CF  NusaCast-Live-v1.8.5-beta.apk
```

## Perhatian

Ini adalah prerelease Beta. Installer Windows belum memakai sertifikat
code-signing publik, dan APK Android memakai debug signing key. Tutup NusaCast
Studio versi lama sebelum memasang pembaruan dan uji dahulu sebelum produksi
penting.
