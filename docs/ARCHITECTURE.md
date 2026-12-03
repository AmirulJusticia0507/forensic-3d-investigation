# Arsitektur Prototipe

## Status

Stack implementasi saat ini: Godot 4.7, GDScript, UI bawaan Godot, dan target desktop native. Engine tambahan, Tauri, Vue, C++, serta WebAssembly tidak digunakan.

## Batas tanggung jawab

| Area | Tanggung jawab |
| --- | --- |
| Scene lokasi | Geometri ruangan, pencahayaan, objek interaktif, dan titik penempatan bukti |
| Interaksi pemain | Input, raycast, prompt, pemeriksaan objek, serta pengiriman aksi interaksi |
| State kasus | Kasus aktif, bukti yang ditemukan, hipotesis, dan hasil evaluasi |
| UI | Briefing, HUD, daftar bukti, dossier, papan bukti, serta laporan akhir |
| Data kasus | Definisi deklaratif kasus, bukti, tersangka, dan jawaban kanonis |

Mulai dengan scene dan script Godot biasa. Pisahkan modul hanya ketika ukuran atau kebutuhan penggunaan ulang membuat pemisahan itu berguna.

## Alur data yang direncanakan

1. Scene lokasi memuat kasus aktif.
2. Pemain mengarahkan kamera ke objek yang dapat diperiksa.
3. Interaksi memvalidasi bahwa objek bisa ditemukan dengan metode yang digunakan.
4. State kasus menandai bukti sebagai ditemukan dan memberi tahu UI.
5. UI menampilkan bukti yang ditemukan.
6. Saat pemain mengirim laporan, validator membandingkan jawaban dan dukungan bukti dengan solusi kasus.

## Format data kasus

Kasus disimpan di `data/cases/case_01.json`. Format ini memuat:

- ID kasus, judul, dan briefing.
- Bukti: ID stabil, jenis, deskripsi, metode penemuan, dan informasi yang dapat dibuka pemain.
- Tersangka: ID stabil, profil, dan pernyataan/alibi.
- Solusi: pelaku, metode, waktu, motif, serta bukti pendukung.

Scene lokasi, terminal, dan validator membaca sumber data kasus yang sama. Dalam prototipe lokal, solusi kanonis berada di JSON untuk memudahkan iterasi. Pisahkan solusi dari konten pemain sebelum distribusi publik.

## Prinsip teknis

- Gunakan ID stabil untuk kasus, bukti, dan tersangka; jangan mengandalkan nama tampilan sebagai identitas.
- Validasi aksi menemukan bukti di logika kasus, bukan hanya dengan menyembunyikan atau menampilkan visual.
- Jaga input pemain terkunci dengan benar saat layar investigasi terbuka.
- Simpan ID kasus, bukti ditemukan, dan koneksi di `user://case_progress.json`; sensitivitas mouse berada di `user://settings.cfg`.
- Ekspor Windows menggunakan preset `Windows Desktop` pada `export_presets.cfg`.
