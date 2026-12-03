# Roadmap MVP

Repo ini sedang membangun prototipe MVP. Selesaikan secara vertikal: setiap langkah sebaiknya menghasilkan sesuatu yang bisa dibuka atau dimainkan sebelum cakupannya diperluas.

## 1. Fondasi proyek Godot

- [x] Buat proyek Godot 4 untuk desktop dengan struktur folder minimal.
- [x] Tetapkan resolusi awal dan konfigurasi renderer Compatibility untuk prototipe.
- [x] Tambahkan scene utama yang dapat dijalankan dari editor.
- [x] Catat versi Godot yang digunakan dan cara membuka proyek.

**Implementasi awal selesai:** proyek memakai Godot 4.7, resolusi awal 1280 x 720, dan scene utama `scenes/main.tscn`. Pemindaian editor Godot 4.7.2 selesai tanpa parser error; sandbox menampilkan peringatan untuk certificate store dan sebagian log di `user://`.

## 2. Prototipe eksplorasi

- [x] Buat satu ruangan blokout menggunakan geometri sederhana.
- [x] Tambahkan kontrol orang pertama, gerak dasar, kamera, dan interaksi melalui raycast.
- [x] Tambahkan satu objek bukti yang dapat diperiksa dan ditandai ditemukan.
- [x] Tampilkan prompt interaksi dan notifikasi bukti ditemukan.

**Implementasi awal selesai:** satu ruangan server, controller WASD + mouse, raycast interaksi tombol E, dan tujuh petunjuk sudah tersedia. Godot 4.7.2 memindai scene dan script tanpa parser error; uji visual/gameplay manual masih disarankan.

## 3. Model kasus dan deduksi dasar

- [x] Tetapkan format data kasus JSON lokal yang sederhana.
- [x] Definisikan ID bukti, tipe bukti, deskripsi, dan metode penemuan.
- [x] Simpan status bukti ditemukan dalam state kasus aktif.
- [x] Buat validasi kesimpulan deterministik berdasarkan jawaban dan bukti yang dikumpulkan.

**Implementasi awal selesai:** `data/cases/case_01.json` dimuat oleh autoload `CaseState`; validator mengembalikan status tiap bidang laporan serta bukti wajib yang belum ditemukan/dilampirkan. Kasus dan jawabannya masih contoh prototipe.

## 4. Antarmuka investigasi

- [x] Tambahkan briefing kasus dan HUD eksplorasi minimal.
- [x] Tambahkan layar daftar bukti dan dossier tersangka.
- [x] Buat papan bukti sederhana yang mencatat koneksi bukti ke tersangka.
- [x] Tambahkan form kesimpulan akhir: pelaku, metode, waktu, dan motif.

**Implementasi awal selesai:** terminal kasus dibuka dengan `Tab`, memperlihatkan briefing/bukti/dossier, mencatat koneksi bukti ke tersangka, dan mengevaluasi laporan akhir. Koneksi yang dilaporkan hanya dihitung untuk tersangka yang dipilih.

## 5. Kasus MVP

- [x] Tetapkan nama resmi kasus pertama: **Silent Exfiltration**.
- [x] Tulis briefing, alur kejadian, tiga profil tersangka, dan solusi kanonis.
- [x] Rinci petunjuk fisik/digital serta metode temuan visual, UV, atau ekstraksi digital.
- [x] Pastikan laporan memerlukan gabungan bukti akses, log penyalinan, aktivitas jaringan, dan jeda CCTV.
- [x] Jalankan smoke test untuk pemuatan kasus, hubungan bukti, laporan benar, dan waktu yang salah.

**Implementasi awal selesai:** tujuh petunjuk berada di scene; alat `1` visual, `2` UV, dan `3` ekstraksi digital hanya membuka petunjuk dengan metode yang sesuai. Kasus memiliki kronologi dan solusi kanonis. Smoke test logika berjalan otomatis; playtest visual lengkap masih perlu dilakukan.

## 6. Penyimpanan dan distribusi

- [x] Simpan progres kasus, bukti ditemukan, dan koneksi secara lokal.
- [x] Tambahkan pengaturan sensitivitas mouse serta alur mulai/lanjutkan kasus.
- [x] Siapkan preset ekspor Windows desktop.
- [x] Build dan jalankan executable hasil ekspor dalam smoke run headless.

**Selesai:** progress smoke test berhasil menyimpan, memuat ulang, dan membersihkan file uji. Build Windows berhasil dibuat dan executable berjalan dengan exit code 0 pada smoke run headless. Uji visual di desktop masih disarankan.

## Keputusan proyek saat ini

- Platform: desktop native.
- Engine: Godot 4.7, renderer Compatibility.
- Format kasus: JSON di `data/cases/`.
- Kasus pertama: **Silent Exfiltration**.
- Detektor anomali sci-fi tidak termasuk MVP; petunjuk panel pendingin memakai bukti fisik/log servis.
