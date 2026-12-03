# Roadmap MVP

Repo ini sedang membangun prototipe MVP. Selesaikan secara vertikal: setiap langkah sebaiknya menghasilkan sesuatu yang bisa dibuka atau dimainkan sebelum cakupannya diperluas.

## 1. Fondasi proyek Godot

- [x] Buat proyek Godot 4 untuk desktop dengan struktur folder minimal.
- [x] Tetapkan resolusi awal dan konfigurasi renderer Compatibility untuk prototipe.
- [x] Tambahkan scene utama yang dapat dijalankan dari editor.
- [x] Catat versi Godot yang digunakan dan cara membuka proyek.

**Implementasi awal selesai:** proyek memakai Godot 4.7, resolusi awal 1280 x 720, dan scene utama `scenes/main.tscn`. Godot 4.7.2 berhasil memindai proyek, tetapi uji jalan headless belum dapat dipastikan karena sandbox memblokir direktori `user://` dan akses certificate store.

## 2. Prototipe eksplorasi

- [x] Buat satu ruangan blokout menggunakan geometri sederhana.
- [x] Tambahkan kontrol orang pertama, gerak dasar, kamera, dan interaksi melalui raycast.
- [x] Tambahkan satu objek bukti yang dapat diperiksa dan ditandai ditemukan.
- [x] Tampilkan prompt interaksi dan notifikasi bukti ditemukan.

**Implementasi awal selesai:** satu ruangan server, controller WASD + mouse, raycast interaksi tombol E, dan kartu akses pertama sudah tersedia. Godot 4.7.2 memindai scene dan script tanpa error parser; uji visual/gameplay manual masih perlu dilakukan.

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

- [ ] Tetapkan satu nama resmi untuk kasus pertama.
- [ ] Tulis briefing, alur kejadian, tiga profil tersangka, dan solusi kanonis.
- [ ] Rinci petunjuk fisik/digital serta bagaimana tiap petunjuk ditemukan.
- [ ] Pastikan setiap kesimpulan penting didukung rangkaian bukti yang dapat dipahami.
- [ ] Uji alur kasus dari briefing sampai laporan akhir.

**Kriteria selesai:** satu kasus dapat diselesaikan dari awal sampai akhir tanpa konten placeholder yang menghalangi.

## 6. Penyimpanan dan distribusi

- [ ] Simpan progres kasus dan status bukti secara lokal.
- [ ] Tambahkan pengaturan dasar dan alur mulai/lanjutkan kasus.
- [ ] Siapkan preset ekspor desktop untuk platform yang dipilih.
- [ ] Verifikasi build hasil ekspor pada lingkungan target.

**Kriteria selesai:** progres dapat dipulihkan dan build desktop dapat dibuka di platform target.

## Keputusan yang perlu dicatat saat ada bukti

- Platform desktop pertama.
- Versi minor Godot dan renderer.
- Format file kasus dan lokasi penyimpanan.
- Apakah detektor anomali dipertahankan sebagai elemen desain.
- Nama final kasus pertama.
