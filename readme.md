# Protocol: TRACE

Protocol: TRACE adalah prototipe game investigasi forensik orang pertama untuk Windows desktop, dibuat dengan Godot 4.7.

## Status proyek

- **Tahap:** prototipe MVP dengan ekspor Windows
- **Genre:** investigasi forensik 3D orang pertama
- **Platform:** Windows desktop
- **Engine:** Godot 4.7, GDScript
- **Scene utama:** `scenes/main.tscn` (blokout ruangan server)

Prototipe mencakup ruang server sederhana, gerak orang pertama, bukti yang dapat diperiksa dengan alat berbeda, model kasus JSON, terminal investigasi, dan validator laporan awal.

## Konsep permainan

Pemain menyelidiki lokasi kejadian, mengumpulkan bukti fisik dan digital, lalu menghubungkan bukti untuk menyusun kesimpulan tentang pelaku, metode, waktu, dan motif.

### Siklus investigasi

1. Membaca briefing kasus.
2. Menjelajahi lokasi dalam sudut pandang orang pertama.
3. Memeriksa objek dan memindai petunjuk menggunakan alat yang tersedia.
4. Menganalisis log, profil, dan bukti di terminal investigasi.
5. Menghubungkan bukti di papan deduksi dan mengirim laporan akhir.

### Alat investigasi

- **Pemindai UV:** menampakkan jejak tersembunyi seperti sidik jari atau residu biologis.
- **Dongle forensik digital:** mengambil log akses, data terminal, atau metadata kamera.
- **Detektor anomali:** tidak termasuk kasus MVP; fokus awal pada petunjuk forensik fisik dan digital.
- **Papan bukti:** menampilkan petunjuk dan hubungan yang dibuat pemain.

## Rancangan MVP

Kasus **Silent Exfiltration** berlangsung di satu ruang server dan kantor riset, dengan tujuh petunjuk dan tiga tersangka. Alat `1` memeriksa petunjuk visual, `2` mengaktifkan UV, dan `3` mengekstrak bukti digital. Konten masih berupa prototipe dan perlu playtest.

Durasi sasaran awal: 15 sampai 20 menit.

## Stack prototipe

- **Engine:** Godot 4.7 dengan renderer Compatibility.
- **Bahasa dan UI:** GDScript dan UI bawaan Godot.
- **Data kasus:** JSON di `data/cases/`.
- **Target:** desktop native Godot.

Integrasi Tauri, Vue, C++, dan WebAssembly tidak digunakan pada prototipe saat ini.

## Arsitektur prototipe

| Bagian | Tanggung jawab |
| --- | --- |
| Engine 3D | Eksplorasi, pencahayaan, interaksi objek, dan penemuan bukti |
| UI investigasi | HUD, terminal, dossier, dan papan bukti di Godot |
| Logika deduksi | Validasi hubungan bukti dan kesimpulan kasus dengan GDScript pada prototipe |
| Build desktop | Ekspor desktop native Godot |

Progres bukti dan koneksi tersimpan otomatis di `user://case_progress.json`. Sensitivitas mouse disimpan di `user://settings.cfg`. Skor numerik belum dibuat.

## Menjalankan prototipe

1. Buka folder repo ini di Godot 4.7 atau versi 4.x yang kompatibel.
2. Jalankan project dengan tombol **Run Project**.
3. Gunakan `WASD` untuk bergerak, mouse untuk melihat, `1/2/3` untuk memilih alat visual/UV/digital, `E` untuk memeriksa bukti, dan `Tab` untuk membuka terminal kasus.

Validasi editor headless: `godot --headless --path . --editor --quit`.

Smoke test data kasus dan penyimpanan: `godot --headless --path . --script res://tests/case_state_smoke.gd`.

## Build Windows

Pasang export template yang cocok dengan versi Godot, lalu jalankan:

```bash
godot --headless --path . --export-release "Windows Desktop" "build/Protocol-TRACE.exe"
```

Executable hasil build berada di `build/` dan tidak disimpan di Git.

## Tahapan yang disarankan

Fondasi, eksplorasi, model kasus, UI investigasi, konten kasus pertama, penyimpanan, dan preset ekspor Windows sudah tersedia. Playtest visual tetap menjadi langkah validasi lanjutan.
