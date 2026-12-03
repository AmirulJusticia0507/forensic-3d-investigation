# Protocol: TRACE

Dokumen ini mencatat proyek game investigasi forensik orang pertama. Fondasi proyek Godot desktop sudah dibuat; gameplay masih dalam tahap prototipe.

## Status proyek

- **Tahap:** prototipe eksplorasi awal
- **Genre:** investigasi forensik 3D orang pertama
- **Platform yang direncanakan:** desktop
- **Engine:** Godot 4.7, GDScript
- **Scene utama:** `scenes/main.tscn` (blokout ruangan server)

**Keputusan awal:** Godot 4 untuk engine 3D, dengan desktop sebagai target pertama. Prototipe mencakup ruang server sederhana, gerak orang pertama, satu bukti yang dapat diperiksa, dan model kasus JSON dengan validator deduksi awal.

## Konsep permainan

Pemain menyelidiki lokasi kejadian, mengumpulkan bukti fisik dan digital, lalu menghubungkan bukti untuk menyusun kesimpulan tentang pelaku, metode, waktu, dan motif.

### Siklus investigasi

1. Membaca briefing kasus.
2. Menjelajahi lokasi dalam sudut pandang orang pertama.
3. Memeriksa objek dan memindai petunjuk menggunakan alat yang tersedia.
4. Menganalisis log, profil, dan bukti di terminal investigasi.
5. Menghubungkan bukti di papan deduksi dan mengirim laporan akhir.

### Alat dan analisis yang diusulkan

- **Pemindai UV:** menampakkan jejak tersembunyi seperti sidik jari atau residu biologis.
- **Dongle forensik digital:** mengambil log akses, data terminal, atau metadata kamera.
- **Detektor anomali (opsional):** menemukan kejanggalan fisik atau elektromagnetik jika elemen fiksi ilmiah dipertahankan.
- **Papan bukti:** menampilkan petunjuk dan hubungan yang dibuat pemain.

## Rancangan MVP

Kasus prototipe berlangsung di satu ruang server dan kantor riset. Sasaran desain awalnya adalah sekitar 15â€“20 menit permainan dan delapan kelompok petunjuk: kartu akses, dua temuan sidik jari, log terminal, log jaringan, rekaman CCTV, anomali panel pendingin, dan berkas tiga tersangka. Rincian serta hubungan sebab-akibatnya masih perlu divalidasi; daftar ini bukan konten yang sudah diimplementasikan.

Nama kerja kasus yang muncul di catatan adalah **Silent Exfiltration** dan **Kasus Kebocoran Prototipe Malam Hari**. Pilih satu nama sebelum produksi konten.

## Arah teknis yang masih perlu diputuskan

Catatan konsep sebelumnya mengusulkan beberapa kombinasi. Untuk memulai prototipe, pilihan awalnya adalah:

- **Engine dan target:** Godot 4, desktop.
- **Antarmuka investigasi:** UI Godot untuk prototipe pertama; opsi Vue belum dibutuhkan.
- **Shell desktop:** ekspor desktop native Godot; Tauri belum dipakai.
- **Mesin deduksi:** GDScript untuk validasi awal; C++/WebAssembly ditunda sampai ada kebutuhan terukur.

Keputusan ini menjaga prototipe awal tetap satu stack dan menghindari integrasi engine dengan UI web sebelum gameplay dasar terbukti. Pilihan tersebut dapat ditinjau lagi setelah prototipe ruangan berjalan.

## Kandidat arsitektur

Jika pendekatan hybrid dipertahankan, tanggung jawab yang diusulkan adalah:

| Bagian | Tanggung jawab kandidat |
| --- | --- |
| Engine 3D | Eksplorasi, pencahayaan, interaksi objek, dan penemuan bukti |
| UI investigasi | HUD, terminal, dossier, dan papan bukti di Godot |
| Logika deduksi | Validasi hubungan bukti dan kesimpulan kasus dengan GDScript pada prototipe |
| Build desktop | Ekspor desktop native Godot |

Format data kasus, mekanisme save, dan aturan skor belum ditetapkan.

## Menjalankan prototipe

1. Buka folder repo ini di Godot 4.7 atau versi 4.x yang kompatibel.
2. Jalankan project dengan tombol **Run Project**.
3. Gunakan `WASD` untuk bergerak, mouse untuk melihat, `E` untuk memeriksa bukti, dan `Esc` untuk melepas mouse.

Validasi editor headless: `godot --headless --path . --editor --quit`.

## Tahapan yang disarankan

1. Buat proyek Godot 4 untuk desktop dan prototipe satu ruangan.
2. Implementasikan kontrol orang pertama, interaksi objek, dan satu bukti yang bisa ditemukan.
3. Tetapkan format data kasus dan validasi kesimpulan sederhana.
4. Tambahkan UI investigasi dan papan bukti setelah loop eksplorasi terbukti.
5. Lengkapi kasus MVP, lalu tambahkan penyimpanan dan packaging.