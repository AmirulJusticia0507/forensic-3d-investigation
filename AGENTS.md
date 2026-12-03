# Panduan Agent — Protocol: TRACE

Dokumen ini mengatur agent otomatis yang bekerja di repository ini.

## Prinsip kerja

- Baca `README.md`, `TODO.md`, dan dokumen terkait sebelum mengubah proyek.
- Kerjakan satu task TODO dalam satu waktu. Jaga perubahan tetap fokus dan perbarui dokumentasi jika keputusan atau status berubah.
- Jangan mengarang fitur, file, hasil uji, atau status implementasi. Bedakan keputusan, usulan, dan hal yang sudah berjalan.
- Gunakan Godot 4, GDScript, dan target desktop sesuai keputusan proyek saat ini. Ajukan perubahan arsitektur sebagai usulan terdokumentasi, jangan diam-diam mengganti stack.
- Hindari dependensi tambahan sebelum kebutuhan jelas. Ikuti pola dan format yang sudah ada.
- Jangan menghapus atau menimpa perubahan pengguna yang tidak terkait.

## Siklus task dan Git

Untuk setiap task yang dikerjakan agent:

1. Pilih task TODO paling awal yang belum selesai dan tidak terblokir, kecuali instruksi kerja secara eksplisit menunjuk task lain.
2. Implementasikan perubahan, tinjau diff, dan jalankan pemeriksaan yang relevan dengan task.
3. Tandai task selesai hanya jika kriteria penerimaannya terpenuhi. Catat pemeriksaan yang tidak dapat dijalankan.
4. Buat commit langsung dengan pesan ringkas dan spesifik.
5. Push commit ke branch kerja saat ini.
6. Setelah push berhasil, lanjutkan ke task TODO berikutnya tanpa meminta konfirmasi pengguna.

Jangan commit perubahan yang dibuat pengguna atau perubahan lain di luar task. Periksa `git status` dan stage hanya file milik task. Jangan gunakan force-push, amend commit yang sudah dibagikan, mengubah riwayat, atau mendorong ke branch protected. Jika commit atau push gagal karena kredensial, jaringan, konflik, kebijakan branch, atau alasan lain, berhenti sebelum mengklaim task selesai, pertahankan perubahan lokal, dan laporkan hambatan secara spesifik. Jangan meminta konfirmasi hanya untuk melanjutkan ke task selanjutnya jika langkah Git berhasil.

## Validasi

- Jalankan pemeriksaan yang relevan dengan perubahan. Untuk perubahan Godot, gunakan editor atau `godot --headless --path . --editor --quit` bila tersedia dan sesuai.
- Jangan menyatakan pemeriksaan lulus jika perintah tidak tersedia atau tidak dijalankan.
- Untuk dokumentasi saja, periksa tautan/path, konsistensi istilah, dan status Git; tidak perlu menjalankan tes aplikasi.

## Batas kerja

- Jangan mengirim pesan, membuka PR, merilis, atau mengubah layanan eksternal tanpa instruksi eksplisit.
- Jangan menyimpan rahasia, token, atau kredensial ke repository.
- Jika task memerlukan keputusan produk yang tidak dapat disimpulkan dari dokumen, lanjutkan pekerjaan independen dan tulis asumsi secara jelas; minta klarifikasi hanya untuk bagian yang benar-benar terblokir.
