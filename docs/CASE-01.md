# Kasus 01 — Silent Exfiltration

## Premis

Pada 14 Oktober, prototipe chip riset Lab Arunika disalin dari ruang server. Kepala riset Raka Pradana mengaku meninggalkan gedung pukul 22:50. Pemain memeriksa satu ruangan, membandingkan catatan fisik dan digital, lalu melaporkan pelaku, metode, waktu, serta motif.

## Kronologi kanonis (WIB)

| Waktu | Kejadian |
| --- | --- |
| 22:50 | Raka mengaku keluar. Tidak ada catatan keluar kartu staf yang cocok. |
| 23:08 | Panel pendingin masuk mode servis dengan kredensial supervisor; segelnya dipotong. |
| 23:10 | CCTV berhenti setelah jadwal retensinya diubah memakai kredensial supervisor. |
| 23:12 | Sesi SSH dari workstation Raka menyalin direktori prototipe. |
| 23:14 | Laptop terdaftar atas nama Raka tersambung ke Wi-Fi lab. |
| 23:17 | CCTV pulih. Tidak ada kartu staf yang tercatat keluar pada rentang itu. |

## Tersangka

| ID | Profil dan pernyataan |
| --- | --- |
| `SUSPECT_01` — Mira Santoso | Teknisi jaringan. Mengaku bertugas di ruang kontrol 22:30–23:30. Sidik jarinya pada cangkir di area umum hanya menunjukkan bahwa ia pernah berada di lab. |
| `SUSPECT_02` — Raka Pradana | Kepala riset. Mengaku meninggalkan gedung 22:50. Memiliki akses supervisor, kunci workstation, dan tekanan utang pribadi. |
| `SUSPECT_03` — Nadia Putri | Analis keamanan. Mengaku berada di pos masuk dan tidak memiliki akses ke workstation riset. Kontraknya akan ditinjau ulang. |

## Bukti dan fungsi deduktif

| ID | Petunjuk | Metode | Makna |
| --- | --- | --- | --- |
| `ACCESS_CARD_01` | Kartu duplikat CL-17, tidak ada di inventaris | Visual | Menunjukkan akses fisik disiapkan di luar proses normal. |
| `FP_VAULT_01` | Sidik jari Raka pada laci prototipe | UV | Mengonfirmasi akses, tetapi bukan waktu akses; perlu dikombinasikan dengan log. |
| `FP_CUP_01` | Sidik jari Mira pada cangkir area umum | UV | Petunjuk pengalih; tidak menempatkannya di ruang server pada waktu kejadian. |
| `SSH_LOG_01` | Sesi supervisor menyalin prototipe pukul 23:12 dari workstation Raka | Ekstraksi digital | Menentukan metode penyalinan dan waktu tindakan utama. |
| `ROUTER_LOG_01` | Laptop Raka tersambung pukul 23:14 | Ekstraksi digital | Membantah alibi bahwa ia sudah meninggalkan gedung. |
| `CCTV_GAP_01` | Retensi kamera diubah sebelum rekaman berhenti 23:10 | Ekstraksi digital | Menghubungkan akses supervisor dengan upaya menutupi kegiatan. |
| `COOLING_LOG_01` | Panel servis dibuka 23:08 dan segelnya dipotong | Visual | Menunjukkan persiapan dan akses ke port pemeliharaan di belakang rak. |

## Solusi kanonis

- **Pelaku:** Raka Pradana (`SUSPECT_02`).
- **Metode:** menduplikasi kredensial akses, mengubah jadwal CCTV, lalu menyalin prototipe melalui sesi SSH supervisor.
- **Waktu:** 23:12 WIB.
- **Motif:** menjual prototipe untuk menutup utang pribadi.
- **Bukti minimum pada validator prototipe:** kartu duplikat, log SSH, log router, dan jeda CCTV. Sidik jari serta panel servis memperkuat urutan kejadian; sidik jari cangkir adalah pengalih.

Validator prototipe memerlukan bukti minimum ditemukan dan dihubungkan ke tersangka yang dilaporkan. Koneksi tidak menyatakan bukti ilmiah dengan sendirinya; dialog kasus harus menjelaskan batas interpretasi setiap temuan.
