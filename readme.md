
Pilihan yang sangat solid. Genre First-Person 3D Forensic & Anomaly Investigation punya rasio effort-to-impact yang paling tinggi untuk solo dev: aset 3D-nya terpusat pada interior detail (ruang kerja, laboratorium, kamar apartemen, ruang server), sementara gameplay intinya bertumpu pada logika deduksi, pemindaian bukti, dan antarmuka terminal/papan bukti.

Jika tetap memanfaatkan kombinasi arsitektur hybrid yang sudah dibahas (Unity / Godot 3D untuk eksplorasi ruangan + C++ untuk mesin logika deduksi/enkripsi bukti + Tailwind CSS untuk terminal komputer in-game & papan bukti interaktif), game ini bakal terasa sangat modern dan immersive.

1. Core Gameplay Loop (Siklus Investigasi per Kasus)
   Olah TKP 3D (First-Person Exploration):
   Pemain berjalan di dalam 1–5 ruangan tertutup, memeriksa benda mencurigakan dengan sudut pandang dekat (inspect mode memutar objek 3D), serta menggunakan alat forensik genggam.

Pemindaian & Ekstraksi Jejak:

UV Light / Luminol Scanner: Mengungkap bercak darah tersembunyi atau sidik jari laten.

Digital Forensics Dongle: Mengambil log akses pintu, metadata foto, atau riwayat percakapan dari laptop/CCTV di TKP.

Anomaly Detector (Opsional/Sci-Fi ringan): Mendeteksi distorsi elektromagnetik atau ketidaksesuaian fisik pada benda yang dimanipulasi.

Analisis di Terminal & Papan Bukti (Web/Tailwind Overlay):
Saat pemain duduk di depan laptop/terminal investigasi atau membuka Evidence Board, layar beralih ke antarmuka bersih berbasis Tailwind CSS:

Mencocokkan sidik jari dengan database tersangka.

Memverifikasi kontradiksi waktu (misal: tersangka mengaku di luar kota jam 21.00, tapi log router Wi-Fi di TKP mencatat koneksi MAC address ponselnya jam 21.14).

Menarik garis benang merah antar-kartu bukti (Node Graph).

Konklusi & Dakwaan (Deduction Report):
Pemain mengisi formulir kesimpulan akhir (Pelaku, Motif, Senjata/Metode, dan Waktu Kejadian) berdasarkan bukti yang tertaut sebelum menutup kasus.

2. Pembagian Tugas Arsitektur Teknis
   Plaintext

+-------------------------------------------------------------------+
|               Desktop Build (Unity / Godot / Tauri)               |
|                                                                   |
|  +-------------------------------------------------------------+  |
|  |         3D First-Person Viewport (Unity / Godot)            |  |
|  |  - Eksplorasi Ruangan, Pencahayaan Atmosferik, Senter UV    |  |
|  |  - Raycast Interaksi Objek & Rotasi 3D Inspect Mode         |  |
|  +------------------------------+------------------------------+  |
|                                 | Event Trigger (Open Terminal)   |
|  +------------------------------v------------------------------+  |
|  |         Forensic OS & Evidence Board (Tailwind CSS)         |  |
|  |  - Papan Bukti Interaktif (Drag & Connect Clues)            |  |
|  |  - Terminal Log Viewer, Database Sidik Jari & Audio Analyzer|  |
|  +------------------------------+------------------------------+  |
|                                 | FFI / Wasm Bridge               |
|  +------------------------------v------------------------------+  |
|  |            Deduction & Case Validator (C++20)               |  |
|  |  - Graf Keterkaitan Bukti (Directed Acyclic Graph)          |  |
|  |  - Validasi Hipotesis & Sistem Scoring Akurasi Investigasi  |  |
+-------------------------------------------------------------------+
3D Engine (Unity HDRP/URP atau Godot 4): Fokus pada atmosfer, pencahayaan volumetrik, efek shader senter UV, dan interaksi raycast terhadap objek di ruangan.

C++ Core (DeductionEngine): Menyimpan struktur graf hubungan bukti (ClueNode dan LogicalLink), memvalidasi apakah kesimpulan pemain didukung bukti valid atau hanya tebakan acak, serta menangani dekripsi file log.

Tailwind CSS UI (Terminal & Evidence Board): Membuat tampilan sistem operasi forensik di dalam game (in-game OS), tabel log jaringan, dan kanvas papan bukti jauh lebih cepat, tajam, dan enak dibaca dibanding membangunnya dengan UI standar game engine.

3. Blueprint Kasus Pertama (Prototipe MVP — 1 Ruangan)
   Untuk memvalidasi game loop secepat mungkin tanpa terjebak pembuatan aset besar:

Lokasi: 1 Ruang Server & Kantor Riset ("Kasus Kebocoran Prototipe Malam Hari").

Jumlah Bukti: 8 petunjuk fisik & digital (1 kartu akses tertinggal, 2 sidik jari di gagang pintu/gelas, 1 log terminal SSH, 1 rekaman CCTV koridor, 3 profil tersangka).

Target Durasi Main MVP: 15–20 menit untuk satu kasus utuh dari masuk ruangan hingga menyusun kesimpulan di papan bukti.



Berikut paket dokumentasi lengkap (blueprint repositori) untuk proyek 3D First-Person Forensic & Anomaly Investigation dengan arsitektur hybrid desktop (3D Viewport + C++20 Deduction Engine + Vue 3 / Tailwind CSS Forensic OS + Tauri v2).

Struktur direktori repositori:

Plaintext

forensic-3d-investigation/
├── README.md
├── AGENTS.md
├── SKILLS.md
├── TODO.md
├── docs/
│   ├── ARCHITECTURE.md
│   └── DESIGN.md
├── core-deduction/         # C++20 Deduction & Evidence Graph Engine (.wasm)
├── scene-3d/               # Proyek 3D First-Person (Unity URP / Godot 4)
├── src/                    # Forensic OS & Evidence Board UI (Vue 3 + Tailwind CSS)
└── src-tauri/              # Desktop Native Wrapper (Tauri v2)

1. README.md
   Markdown

# Protocol: TRACE — 3D First-Person Forensic Investigation

Game investigasi forensik orang pertama (*first-person 3D*) berbasis desktop yang memadukan eksplorasi TKP atmosferik dengan analisis forensik digital dan papan deduksi interaktif. Pemain memeriksa lokasi tertutup (1–5 ruangan per kasus), memindai jejak fisik maupun anomali digital, mengekstrak log perangkat, dan menyusun graf bukti untuk membuktikan dakwaan.

## Fitur Utama (MVP)

- **First-Person 3D Crime Scene Exploration:** Eksplorasi ruangan tertutup dengan kontrol pergerakan FPS, *raycast object inspection* (memutar dan memperbesar objek 3D), serta alat pemindai genggam.
- **Forensic Scanner Suite:**
  - *UV / Luminol Light:* Mengungkap sidik jari laten dan residu biologis tak kasat mata.
  - *Digital Extraction Dongle:* Mengunduh log akses pintu, riwayat SSH/terminal, dan metadata CCTV dari perangkat di TKP.
- **Forensic OS & Evidence Board (Tailwind CSS):** Antarmuka komputer investigasi in-game untuk mencocokkan database sidik jari, memverifikasi linimasa alibi, dan menarik benang merah antar-kartu bukti (*Node Graph*).
- **Deterministic Deduction Engine (C++20):** Validasi graf hubungan bukti (*Directed Acyclic Graph*) untuk menilai akurasi kesimpulan pemain tanpa tebakan acak.

## Tech Stack

- **Desktop Shell:** Tauri v2 (Rust backend + native OS WebView2, hasil build `.exe` ringan)
- **3D Engine Viewport:** Unity (URP WebGL) atau Godot 4 (HTML5/Wasm export)
- **Forensic OS & HUD:** Vue 3 (Composition API) + TypeScript + Tailwind CSS + Pinia
- **Core Deduction Engine:** C++20 dikompilasi ke WebAssembly (`.wasm`) via Emscripten

## Prasyarat & Cara Menjalankan (Local Development)

```bash
# 1. Install dependencies frontend & Tauri CLI
npm install

# 2. Kompilasi engine deduksi C++20 ke WebAssembly
npm run build:wasm

# 3. Jalankan mode development desktop (Tauri + Vite)
npm run tauri dev

# 4. Build installer desktop mandiri (.exe / .msi)
npm run tauri build

---

### 2. `AGENTS.md`
```markdown
# AGENTS.md — Pedoman Pengembangan AI Coding Agent

Dokumen ini menjadi standar teknis wajib bagi seluruh AI coding agents yang menulis atau memodifikasi kode dalam repositori **Protocol: TRACE**.

## 1. Pemisahan Tanggung Jawab (Strict Layering)
- **C++20 Core (`core-deduction/`):** Hanya berisi struktur data bukti (`ClueNode`), hubungan logis (`EvidenceEdge`), algoritma validasi graf deduksi (`DeductionGraph`), dan dekripsi file kasus. Dilarang menyertakan dependensi UI atau API sistem operasi agar tetap portabel ke `.wasm`.
- **3D Engine (`scene-3d/`):** Hanya menangani pergerakan kamera FPS, pencahayaan ruangan, shader senter UV, animasi *inspect* objek 3D, dan pengiriman ID bukti saat dipindai. Dilarang menyimpan logika pencocokan alibi atau validasi dakwaan di dalam skrip C#/GDScript.
- **Forensic OS UI (`src/`):** Merender HUD minimalis saat eksplorasi 3D dan mengambil alih layar saat pemain membuka **Evidence Board** atau **Forensic Terminal**. Seluruh state kasus dikelola melalui Pinia (`useCaseStore.ts`).
- **Tauri Native (`src-tauri/`):** Mengelola penyimpanan *save progress* kasus ke direktori `AppData` lokal serta manajemen kursor dan mode layar penuh (*fullscreen*).

## 2. Protokol Komunikasi Antar-Layer (`Bridge Contract`)
Seluruh komunikasi antara 3D Viewport dan Web UI wajib melewati `src/bridge/forensicBridge.ts`:
- **3D $\rightarrow$ Web UI:**
  - `window.onClueDiscovered(clueId, scanMethod)`: Dipicu saat pemain memindai objek dengan senter UV atau dongle digital.
  - `window.onTerminalInteract(deviceId)`: Dipicu saat pemain berinteraksi dengan laptop/PC di TKP untuk membuka tampilan terminal forensik.
- **Web UI $\rightarrow$ 3D:**
  - `bridge.setPlayerControlLocked(isLocked: boolean)`: Mengunci pergerakan FPS dan melepas *pointer lock* kursor saat pemain membuka Evidence Board atau Terminal.

## 3. Aturan UI/UX & Styling
- **Mode Eksplorasi 3D:** HUD harus sangat minimalis (titik *crosshair* tengah, indikator alat aktif di pojok kanan bawah, notifikasi singkat saat bukti baru ditemukan) agar atmosfer 3D tetap imersif.
- **Mode Forensic OS / Evidence Board:** Gunakan palet gelap taktis (`slate-950` / `zinc-900`), font *monospace* (`JetBrains Mono`) untuk log jaringan/terminal, dan aksen warna `cyan-400` (petunjuk digital), `amber-400` (bukti fisik), serta `emerald-500` (hipotesis terverifikasi).
3. SKILLS.md
Markdown


# SKILLS.md — Kapabilitas & Modul Domain

Daftar modul keahlian teknis yang membangun arsitektur **Protocol: TRACE**.

## Skill 1: C++20 Deduction & Graph Validator (`cpp-deduction-core`)
- **Lokasi:** `core-deduction/`
- **Tujuan:** Memvalidasi rantai logika pemain secara matematis agar kasus tidak bisa diselesaikan hanya dengan menebak.
- **Tanggung Jawab:**
  - Merepresentasikan seluruh petunjuk dan hipotesis sebagai *Directed Acyclic Graph* (DAG).
  - Menghitung skor konsistensi bukti (*Consistency Score*) dan mendeteksi kontradiksi alibi tersangka.
  - Mengekspor fungsi C ABI (`load_case_data()`, `register_clue()`, `link_evidence()`, `evaluate_verdict()`).

## Skill 2: 3D Crime Scene & UV Shader (`3d-forensic-viewport`)
- **Lokasi:** `scene-3d/`
- **Tujuan:** Menyajikan lingkungan TKP 3D tertutup dengan pencahayaan realistis/atmosferik dan interaksi inspeksi objek.
- **Tanggung Jawab:**
  - Kontrol karakter First-Person (jalan, jongkok, *zoom* pandangan).
  - Sistem *3D Object Inspector* (mengangkat objek ke depan kamera dan memutarnya 360 derajat untuk mencari detail tersembunyi).
  - Shader khusus *UV Light Reveal* yang hanya merender tekstur bercak/sidik jari saat terkena sorotan lampu UV.

## Skill 3: Forensic OS & Evidence Board (`tailwind-evidence-board`)
- **Lokasi:** `src/components/forensic-os/`
- **Tujuan:** Menyediakan ruang kerja analisis bukti berbasis web yang tajam dan interaktif.
- **Tanggung Jawab:**
  - Kanvas **Evidence Board** berbasis SVG/HTML (drag-and-drop kartu bukti, tarik garis penghubung sebab-akibat, beri label catatan).
  - Aplikasi in-game: *Fingerprint Matcher*, *Access Log Viewer*, *CCTV Frame Scrubber*, dan *Suspect Dossier*.

## Skill 4: Tauri Desktop Shell (`tauri-native-integration`)
- **Lokasi:** `src-tauri/`
- **Tujuan:** Membungkus game menjadi aplikasi desktop native dengan manajemen kursor dan penyimpanan lokal yang mulus.
- **Tanggung Jawab:**
  - Menyimpan status investigasi dan posisi kartu di Evidence Board ke file JSON lokal.
  - Mengatur transisi halus antara *FPS Pointer Lock* dan kursor bebas OS.
4. docs/ARCHITECTURE.md
Markdown


# Arsitektur Sistem — Protocol: TRACE

## 1. Diagram Arsitektur Hybrid
```text
+-----------------------------------------------------------------------+
|                     Tauri v2 Desktop Window (.exe)                    |
|                                                                       |
|  +-----------------------------------------------------------------+  |
|  |       Web UI Overlay (Vue 3 + TypeScript + Tailwind CSS)        |  |
|  |  - HUD Eksplorasi Minimalis (Crosshair, Scanner Mode, Toast)    |  |
|  |  - Forensic OS Modal (Evidence Board Graph, Terminal, Dossier)  |  |
|  |                                                                 |  |
|  |  +-----------------------------------------------------------+  |  |
|  |  |        3D First-Person Viewport (Unity / Godot 3D)        |  |  |
|  |  |  - Interior TKP, Pencahayaan, UV Shader, 3D Inspect       |  |  |
|  |  +-----------------------------+-----------------------------+  |  |
|  +--------------------------------|--------------------------------+  |
|                                   | ForensicBridge (JS <-> Engine)    |
|  +--------------------------------v--------------------------------+  |
|  |                Pinia Case Store (`useCaseStore`)                |  |
|  +--------------------------------+--------------------------------+  |
|                                   | WebAssembly FFI / Worker          |
|  +--------------------------------v--------------------------------+  |
|  |          C++20 Deduction Engine (`deduction_core.wasm`)         |  |
|  |  - Clue Registry -> Evidence DAG -> Alibi & Verdict Validator   |  |
|  +-----------------------------------------------------------------+  |
|                                   | Tauri IPC Commands                |
|  +--------------------------------v--------------------------------+  |
|  |           Rust Backend (Tauri): Save/Load Case Progress         |  |
+-----------------------------------------------------------------------+
2. Alur Data Investigasi (End-to-End Flow)
Penemuan Bukti di Ruang 3D:
Pemain mengarahkan senter UV ke gagang pintu brankas 
→
→ Shader UV menampilkan pola sidik jari 
→
→ Pemain menekan tombol E (Scan) 
→
→ 3D Engine memanggil window.onClueDiscovered("CLUE_FP_VAULT", "UV_SCAN").

Registrasi ke C++ Core:forensicBridge.ts meneruskan event ke Pinia Store dan memanggil fungsi Wasm C++ register_clue("CLUE_FP_VAULT") untuk membuka akses metadata bukti tersebut.

Analisis di Evidence Board (Tailwind CSS):
Pemain menekan Tab untuk membuka Forensic OS. Kontrol 3D dikunci (setPlayerControlLocked(true)), dan kartu bukti baru muncul di kanvas papan bukti.

Penyusunan & Validasi Deduksi:
Pemain menarik garis hubungan antara CLUE_FP_VAULT (Sidik jari di brankas) dengan SUSPECT_02 (Profil Kepala Riset) dan CLUE_LOG_04 (Log akses pintu jam 23:40). C++ DeductionEngine mengevaluasi apakah graf bukti memenuhi syarat minimal untuk membuktikan hipotesis Pelaku dan Waktu Kejadian.

3. Struktur Data Kasus (assets/cases/case_01.json)
Setiap kasus didefinisikan secara deklaratif dalam file JSON terenkripsi/terstruktur yang dimuat oleh C++ dan 3D Engine saat memulai skenario:

caseId, title, briefing

clues[]: Daftar ID bukti, tipe (physical | digital | anomaly), metode deteksi (visual | uv | dongle), dan teks deskripsi.

suspects[]: Profil tersangka, data biometrik (sidik jari/MAC address), dan pernyataan alibi.

solutionGraph: Daftar edge logis wajib (sourceClueId 
→
→ targetClueId 
→
→ hypothesisTag) yang menjadi kunci jawaban sah.


---

### 5. `docs/DESIGN.md`
```markdown
# Game Design Document (GDD) — Protocol: TRACE

## 1. Identitas & Atmosfer
- **Genre:** First-Person 3D Detective / Forensic & Anomaly Investigation
- **Referensi Utama:** *Shadows of Doubt*, *Return of the Obra Dinn*, *Observation*, *Orwell*
- **Atmosfer:** *Neo-noir* teknologi modern; ruangan tertutup dengan pencahayaan kontras tinggi (lampu ruangan redup, cahaya monitor biru dingin, sorotan senter UV ungu).

## 2. Core Gameplay Loop
1. **Briefing:** Pemain membaca ringkasan insiden sebelum memasuki TKP.
2. **Olah TKP (3D Exploration):** Menyisir ruangan menggunakan tiga mode pandangan:
   - *Normal Vision:* Interaksi standar, membuka laci, memutar objek 3D (*Inspect Mode*).
   - *UV Scanner (`[1]`):* Mendeteksi jejak biologis, sidik jari, dan tanda tersembunyi.
   - *Digital / Anomaly Detector (`[2]`):* Mendeteksi perangkat aktif, sinyal nirkabel tersembunyi, atau anomali elektromagnetik.
3. **Forensic OS & Evidence Board (`[Tab]`):** Mengolah bukti mentah di terminal (mencocokkan sidik jari, memfilter log server, memeriksa metadata CCTV) dan merangkai keterkaitan bukti di papan deduksi.
4. **Laporan Dakwaan (Final Verdict):** Mengisi 4 pilar kesimpulan kasus (**Pelaku**, **Metode/Alat**, **Waktu Kejadian**, **Motif**) beserta bukti pendukung utamanya.

## 3. Sistem Penilaian & Konsekuensi
- **Akurasi Deduksi (0–100%):** Dihitung oleh C++ `DeductionEngine` berdasarkan rasio kesimpulan benar dibanding total hipotesis, dikurangi penalti jika pemain menautkan bukti yang tidak relevan (*false correlation*).
- **Peringkat Investigator:**
  - `S` (95–100%): Seluruh bukti kunci tertaut sempurna tanpa kesalahan dakwaan.
  - `A` (80–94%): Pelaku dan metode benar, melewatkan 1–2 bukti sekunder.
  - `B` (60–79%): Pelaku benar namun rantai bukti belum lengkap.
  - `F` (< 60%): Salah mendakwa tersangka atau bukti tidak cukup kuat di pengadilan.

## 4. Desain Kasus #1 (Prototipe MVP — 1 Ruangan)
- **Judul Kasus:** *Silent Exfiltration* (Kebocoran Prototipe Chip AI)
- **Lokasi TKP:** Ruang Server & Meja Kerja Utama Laboratorium Riset (1 ruangan terbagi 2 zona dengan sekat kaca).
- **Target Durasi:** 15–20 menit.
- **Bukti Inti (8 Item):**
  1. Kartu akses fisik terjatuh di bawah rak server (`Visual`).
  2. Sidik jari laten pada gagang pintu ruang server (`UV Light`).
  3. Cangkir kopi dengan residu sidik jari di meja kerja utama (`UV Light`).
  4. Log autentikasi SSH pada terminal workstation (`Digital Dongle`).
  5. Log router Wi-Fi yang mencatat MAC address asing pukul 23:12 (`Digital Dongle`).
  6. Rekaman CCTV sudut ruangan dengan stempel waktu yang sempat terputus 3 menit (`Terminal App`).
  7. Anomali medan magnet pada panel kontrol pendingin server (`Anomaly Detector`).
  8. Berkas 3 profil staf riset beserta pernyataan alibi masing-masing (`Dossier`).
6. TODO.md
Markdown


# TODO.md — Roadmap Pengembangan MVP

## Fase 1: Fondasi Hybrid & Bridge Komunikasi
- [ ] Inisialisasi proyek Tauri v2 + Vue 3 + TypeScript + Tailwind CSS + Pinia.
- [ ] Siapkan proyek C++20 (`core-deduction/`) dan skrip kompilasi Emscripten ke `deduction_core.wasm`.
- [ ] Buat *scene* dasar ruangan TKP 3D di Unity / Godot 4 dengan kontrol *First-Person Controller* (jalan, jongkok, *raycast interact*).
- [ ] Implementasikan `forensicBridge.ts` untuk menghubungkan event pemindaian bukti 3D ke Pinia Store dan penguncian kursor saat membuka UI.

## Fase 2: Mekanik Forensik 3D (TKP)
- [ ] Buat sistem *3D Object Inspect Mode* (mengangkat dan memutar objek bukti di depan kamera).
- [ ] Implementasikan shader/material *UV Light Reveal* untuk menampilkan sidik jari dan bercak tersembunyi.
- [ ] Buat interaksi terminal komputer di dalam ruangan 3D sebagai pemicu membuka **Forensic OS**.
- [ ] Bangun 1 ruangan lengkap untuk **Kasus #1: Silent Exfiltration** beserta penempatan 8 objek bukti.

## Fase 3: Forensic OS & Evidence Board (Tailwind CSS)
- [ ] Bangun tampilan desktop **Forensic OS** dengan aplikasi: *Evidence Board*, *Fingerprint Matcher*, *Log Viewer*, dan *Suspect Dossier*.
- [ ] Implementasikan kanvas interaktif **Evidence Board** (drag kartu bukti, tarik garis penghubung SVG antar-kartu, hapus koneksi).
- [ ] Integrasikan C++ `DeductionEngine` untuk memvalidasi graf koneksi bukti dan menghitung skor akhir dakwaan.

## Fase 4: Audio Atmosferik, Save System & Packaging
- [ ] Implementasikan Tauri Command (Rust) untuk menyimpan progres investigasi dan tata letak papan bukti ke disk lokal.
- [ ] Tambahkan *ambient sound* ruangan server, efek suara senter UV, dan *click feedback* terminal.
- [ ] Lakukan *playtesting* penuh Kasus #1 dan build installer desktop (`npm run tauri build`).
```
