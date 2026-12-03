# Rancangan Game — Protocol: TRACE

## Ringkasan

Game investigasi forensik orang pertama untuk desktop. Pemain memeriksa lokasi, mengumpulkan petunjuk fisik dan digital, menganalisis informasi, lalu menyusun kesimpulan yang dapat ditelusuri kembali ke bukti.

## Pilar pengalaman

- **Observasi:** pemain perlu memperhatikan objek, lingkungan, dan ketidaksesuaian detail.
- **Analisis:** alat membuka informasi yang tidak tampak pada pemeriksaan biasa.
- **Penalaran:** kesimpulan dibangun dari bukti, bukan keberuntungan atau tebakan.
- **Kejelasan:** pemain dapat mengetahui apa yang ditemukan dan mengapa suatu kesimpulan dinilai kuat atau lemah.

## Loop permainan

1. Membaca briefing.
2. Menjelajahi lokasi dan memeriksa objek.
3. Menggunakan alat untuk mengungkap bukti tertentu.
4. Membaca log, dossier, dan hasil ekstraksi.
5. Menghubungkan bukti dan membuat hipotesis.
6. Mengirim laporan akhir dengan pelaku, metode, waktu, dan motif.

## MVP pertama

- Satu lokasi: ruang server dan kantor riset kecil.
- Satu kasus dengan tiga tersangka.
- Durasi target awal 15–20 menit; validasi melalui playtest.
- Kelompok bukti yang direncanakan: kartu akses, dua temuan sidik jari, log terminal, log jaringan, rekaman CCTV, anomali panel pendingin, dan dossier tersangka.
- Untuk prototipe awal, gunakan geometri sederhana dan satu atau dua bukti. Jangan membuat semua aset sebelum alur interaksi terbukti.

## Alat investigasi

- **Pemeriksaan biasa:** membaca, membuka, atau memutar objek yang relevan.
- **UV:** menampakkan jejak tersembunyi yang sudah ditetapkan kasus.
- **Ekstraksi digital:** membuka log atau metadata pada perangkat tertentu.
- **Detektor anomali:** fitur opsional yang perlu diputuskan sebelum produksi konten; hindari mencampurnya dengan bukti forensik realistis tanpa aturan fiksi yang konsisten.

## Penyelesaian kasus

Laporan akhir meminta empat bidang: pelaku, metode, waktu, dan motif. Validator harus memberikan umpan balik yang menjelaskan bidang mana yang benar dan bukti pendukung apa yang belum dikumpulkan atau dihubungkan. Sistem skor numerik dan peringkat ditunda sampai aturan evaluasi dapat dijelaskan dan diuji.

## Pertanyaan desain terbuka

- Apakah tema anomali supernatural/sci-fi dipertahankan?
- Bagaimana pemain membuat hubungan bukti di UI?
- Apakah petunjuk wajib untuk menyelesaikan kasus atau hanya memengaruhi kualitas laporan?
- Nama resmi kasus pertama: *Silent Exfiltration* atau nama lokal yang setara.
