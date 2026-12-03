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

- [ ] Tetapkan format data kasus lokal yang sederhana.
- [ ] Definisikan ID bukti, tipe bukti, deskripsi, dan metode penemuan.
- [ ] Simpan status bukti ditemukan dalam state kasus.
- [ ] Buat validasi kesimpulan sederhana berdasarkan bukti yang dikumpulkan.

**Kriteria selesai:** kasus contoh dapat dimuat dan kesimpulan dapat dinilai secara deterministik dengan pesan hasil yang jelas.

## 4. Antarmuka investigasi

- [ ] Tambahkan briefing kasus dan HUD eksplorasi minimal.
- [ ] Tambahkan layar daftar bukti dan dossier tersangka.
- [ ] Buat papan bukti sederhana yang menunjukkan petunjuk dan koneksi pemain.
- [ ] Tambahkan form kesimpulan akhir: pelaku, metode, waktu, dan motif.

**Kriteria selesai:** pemain dapat melihat bukti yang sudah ditemukan, menyusun hipotesis, dan mengirim kesimpulan.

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
