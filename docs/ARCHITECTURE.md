# Arsitektur Awal

## Status

Ini adalah rancangan untuk prototipe, bukan deskripsi implementasi yang sudah ada. Stack saat ini: Godot 4, GDScript, UI bawaan Godot, dan target desktop native. Engine tambahan, Tauri, Vue, C++, serta WebAssembly tidak termasuk dalam fondasi prototipe.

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

## Kontrak data kandidat

Format final belum dipilih. Untuk MVP, struktur kasus setidaknya perlu menyatakan:

- ID kasus, judul, dan briefing.
- Bukti: ID stabil, jenis, deskripsi, metode penemuan, dan informasi yang dapat dibuka pemain.
- Tersangka: ID stabil, profil, dan pernyataan/alibi.
- Solusi: pelaku, metode, waktu, motif, serta bukti pendukung.

Hindari menyimpan solusi kanonis di UI atau pada objek scene individual. Satu sumber data kasus harus digunakan oleh eksplorasi, UI, dan validator. Pertimbangkan pemisahan data solusi dari data yang terlihat pemain sebelum kasus dikemas untuk distribusi.

## Prinsip teknis

- Gunakan ID stabil untuk kasus, bukti, dan tersangka; jangan mengandalkan nama tampilan sebagai identitas.
- Validasi aksi menemukan bukti di logika kasus, bukan hanya dengan menyembunyikan atau menampilkan visual.
- Jaga input pemain terkunci dengan benar saat layar investigasi terbuka.
- Mulai dari penyimpanan lokal sederhana setelah state kasus stabil.
- Tetapkan format dan lokasi data melalui implementasi nyata sebelum menulis instruksi build yang lebih rinci.
