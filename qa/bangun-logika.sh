#!/usr/bin/env bash
# Rakit modul murni aplikasi menjadi .mjs di /tmp, supaya uji *-logika bisa
# mengimpornya langsung tanpa peramban.
#
# Uji logika mengimpor dari '/tmp/<modul>.mjs', bukan dari src — jadi tanpa
# skrip ini uji tersebut hanya jalan di mesin yang kebetulan pernah merakit
# berkasnya dengan tangan, dan `/tmp` kosong setiap kali kotak pasir
# dimulai ulang. Kegagalannya tidak kentara: impor gagal, bukan asersi.
#
# Pakai: bash /home/user/drillkit/qa/bangun-logika.sh
set -eu
# Mengapa tidak lagi `cd /home/user/drillkit`: alamat itu hanya benar di satu
# mesin. Skrip ini terletak di dalam folder `qa/`, jadi folder proyeknya
# selalu satu tingkat di atasnya — di mana pun proyeknya disalin.
cd "$(dirname "$0")/.."
ESBUILD=./node_modules/.bin/esbuild
[ -x "$ESBUILD" ] || { echo "esbuild tidak ketemu"; exit 1; }

rakit() {
  local src="$1" nama="$2"
  "$ESBUILD" "$src" --bundle --format=esm --platform=neutral \
    --outfile="/tmp/$nama.mjs" --log-level=warning
  printf "  %-24s <- %s\n" "$nama.mjs" "$src"
}

echo "== merakit modul untuk uji logika =="
rakit src/lib/modePerangkat.ts modePerangkat
rakit src/lib/bagikan.ts      bagikan
rakit src/lib/zip.ts          zip
# #27 — jembatan MuseScore (.mscz/.mscx → MusicXML) & tarik peta tempo dari partitur.
rakit src/lib/xmlRingan.ts    xmlRingan
rakit src/lib/mscz.ts         mscz
rakit src/lib/petaPartitur.ts petaPartitur
rakit src/lib/metronome.ts    metronome
# TempoTimeline is the shared evaluator for metronome, recordings, and drills.
rakit src/lib/tempoTimeline.ts tempoTimeline
# N7 — birama & ulang ikut dirakit: hitungan waktu lagu kini menerima
# tempo per birama, dan satu-satunya cara mengujinya tanpa peramban adalah
# mengimpor modulnya langsung (uji-birama & uji-panjang-lagu juga butuhnya).
rakit src/lib/birama.ts       birama
rakit src/lib/ulang.ts        ulang
# N8 — uji-gabung-musik & uji-setlist mengimpor '/tmp/gabung.mjs' dan
# '/tmp/setlist.mjs'. Tanpa dua baris ini mereka mogok pada baris impornya
# (ERR_MODULE_NOT_FOUND) — kegagalan yang tampak seperti "uji ini tidak
# punya ringkasan", padahal modulnya yang belum dirakit.
rakit src/lib/gabungMusik.ts  gabung
# #5 sisa — penggaris hitungan, bantuan, dan pecah/gabung set.
rakit src/lib/segmenDrill.ts segmen
rakit src/lib/setlist.ts      setlist
# N12 — pemeriksa situs: modul murni, diuji tanpa peramban.
rakit src/lib/situs.ts        situs
# N13 — pendeteksi rilis baru: modul murni, diuji tanpa peramban.
rakit src/lib/rilis.ts        rilis
# N15 — field.ts: modul terbesar aplikasi, baru sekarang punya uji logika.
rakit src/lib/field.ts        lapangan
# N14 — dua belas modul berikut punya rangkaian uji sendiri
# (*-logika) tetapi TIDAK PERNAH dirakit, sehingga uji itu mogok pada
# baris impornya (ERR_MODULE_NOT_FOUND) dan tidak pernah masuk daftar
# regresi. Rangkaian yang tidak dijalankan sama dengan tidak ada.
rakit src/lib/evaluasi.ts     evaluasi
rakit src/lib/analitik.ts     analitik
rakit src/lib/kemajuan.ts     kemajuan
rakit src/lib/kunciLayar.ts   kunciLayar
rakit src/lib/latihan.ts      latihan
rakit src/lib/lomba.ts        lomba
rakit src/lib/runsheet.ts     runsheet
rakit src/lib/pindah.ts       pindah
rakit src/lib/repertoar.ts    repertoar
rakit src/lib/sesi.ts         sesi
rakit src/lib/gerak.ts        gerak
# Nama berkasnya `csvk`, bukan `csvKoordinat` — mengikuti impor ujinya.
rakit src/lib/csvKoordinat.ts csvk
# 1a — riwayat formasi. Ujinya butuh DUA modul: mesin riwayatnya sendiri,
# dan `db` untuk menyiapkan drill & set yang akan difoto. Keduanya membuka
# basis data IndexedDB bernama sama, jadi tulisan dari yang satu terbaca
# oleh yang lain.
rakit src/lib/riwayat.ts    riwayat
rakit src/db/db.ts          dbk
# 1b — simpan otomatis ke berkas. Modulnya mengimpor `backup.ts`,
# jadi ikut terbawa ke dalam bundelnya.
rakit src/lib/simpanOtomatis.ts simpanOtomatis
# C2 — kuis/hafalan anggota: penyusunan soal, penilaian, acakan berbenih.
rakit src/lib/kuis.ts kuis
# C3 — pengingat jadwal: jendela sesi, ingatan harian, berkas .ics.
rakit src/lib/pengingat.ts pengingat
# J1 — polesan: transposisi penala, ambang predikat laporan, panduan anggota.
rakit src/lib/tuner.ts tuner
rakit src/lib/laporan.ts laporan
rakit src/lib/panduan.ts panduan
# Satu anggota, dua nama — pencocokan, penggabungan, panggilan.
rakit src/lib/namaAnggota.ts namaAnggota
# Terbitkan ke anggota — GitHub Contents, pemberitahuan, berkas grup.
rakit src/lib/terbit.ts terbit
# Bagian kedua #2 — kunci pribadi AES-256-GCM & data terkunci.
rakit src/lib/kunci.ts kunci
# #3 — jadwal: kalender bulan, agenda, seri mingguan, cetak & .ics gabungan.
rakit src/lib/kalender.ts kalender
# #4 — tempo latihan: persen/BPM, naik otomatis, simpanan per lagu.
rakit src/lib/tempoLatihan.ts tempoLatihan
# #6 — rekaman lagu: hash, sidik jari, konversi lini masa audio & segmen.
# Dipakai juga oleh uji #11a: hash partitur memakai ulang `hitungHashAudio`
# (SHA-256 atas bita apa pun), jadi tidak ada salinan kedua di aplikasi.
rakit src/lib/rekaman.ts rekaman
# #11a — partitur: deteksi dari bita, ringkasan MusicXML tanpa render, dan
# keputusan pasang (D1 `.mxl` ditolak di jalur sinkron, D4 gagal ringkas tetap dipasang).
# Modulnya murni tanpa impor, jadi berkas ini yang merakitnya sendirian.
rakit src/lib/partitur.ts partitur
# #11b — pengurai arsip .mxl (Central Directory ZIP + DecompressionStream deflate-raw).
rakit src/lib/mxl.ts      mxl
# #11c — klasifikasi part/section & penyusun HTML cetak murni hex.
rakit src/lib/partiturBagian.ts partiturBagian
rakit src/lib/partiturCetak.ts  partiturCetak
# #11d — frasa latihan per perangkat, geometri sorot birama, & tautan frasa↔set drill.
rakit src/lib/partiturFrasa.ts  partiturFrasa
# #13 — penyaring partitur per suara di paket anggota & pengurai bunyi notasi WebAudio.
rakit src/lib/partiturPaket.ts  partiturPaket
rakit src/lib/partiturBunyi.ts  partiturBunyi
# #28 — Studio Perkusi: pengenal alat battery, lapisan sticking + revisi lapangan, pemanasan.
rakit src/lib/perkusiAlat.ts      perkusiAlat
rakit src/lib/perkusiSticking.ts  perkusiSticking
rakit src/lib/pemanasanPerkusi.ts pemanasanPerkusi
# Roadmap Battery: registri lokal C.1, denominator, dan gerbang yang berstatus rencana.
rakit src/lib/kurikulumBattery.ts kurikulumBattery
# #14 — matriks setoran hafalan: jenjang bertahap, ringkasan kesiapan, & cetak A4 hex.
rakit src/lib/setoran.ts        setoran
# #15 — kolaborasi multi-pelatih seksi & log perubahan show otomatis (I1).
rakit src/lib/kolaborasiSeksi.ts kolaborasiSeksi
rakit src/lib/logPerubahan.ts    logPerubahan
# #16 — koreografi visual lanjut: generator bentuk cepat & properti bergerak.
rakit src/lib/bentukFormasi.ts   bentukFormasi
rakit src/lib/propertiGerak.ts   propertiGerak
# #17 — lembar hitungan Color Guard (Count Sheet) & buku saku visual hex murni.
rakit src/lib/countSheet.ts      countSheet
# #18 — manajemen inventaris alat, fitting seragam, & manifes logistik hari lomba.
rakit src/lib/inventarisLogistik.ts      inventarisLogistik
rakit src/lib/inventarisLogistikCetak.ts inventarisLogistikCetak
# #19 — Mode Kirab / Street Parade: susunan Banjar × Saf, tikungan 90°, VIP, & kalkulator rute.
rakit src/lib/parade.ts                  parade
rakit src/lib/paradeCetak.ts             paradeCetak
# #20 — Simulasi Penilaian Juri (Caption Recap Sheet) & Judge Tape berpenanda waktu.
rakit src/lib/penilaianJuri.ts           penilaianJuri
rakit src/lib/penilaianJuriCetak.ts      penilaianJuriCetak
rakit src/lib/judgeTapeZip.ts            judgeTapeZip
# #21 — Audisi Anggota Baru, Surat Dispensasi, Kartu Medis AES-256-GCM, Buku Kas, & Arsip Musim.
rakit src/lib/administrasiUnit.ts        administrasiUnit
rakit src/lib/administrasiUnitCetak.ts   administrasiUnitCetak
# #23 — Titik Singgah (Midsets), Tags Lintas-Seksi, Mesin Pointer Tablet/Stylus, & Palet Ctrl+K.
rakit src/lib/tagAnggota.ts              tagAnggota
rakit src/lib/mesinPointer.ts            mesinPointer
rakit src/lib/paletPerintah.ts           paletPerintah
rakit src/lib/shortcut.ts                shortcut
# #24 — Pemeriksa Tabrakan Lintasan, Kerataan Interval, & Penyelesai Silang 1-Klik.
rakit src/lib/tabrakanDrill.ts           tabrakanDrill
# #25 — Pratinjau Perspektif Tribun Juri, Kontras Seragam/Bendera, & Ekspor Video (.webm).
rakit src/lib/perspektifTribun.ts        perspektifTribun
rakit src/lib/eksporVideoDrill.ts        eksporVideoDrill
# #26 — Buku Saku Generasi Baru: penjejak lintasan bersama, xCounts, dress, hole, bayangan, cleaning.
rakit src/lib/jejakJalur.ts              jejakJalur
rakit src/lib/bukuSakuPemain.ts          bukuSakuPemain
rakit src/lib/tindakLanjut.ts            tindakLanjut
rakit src/lib/cleaningCetak.ts           cleaningCetak
# #7 — satu pintu buka berkas: deteksi isi, pratinjau, nama jelas, aturan mode.
rakit src/lib/bukaBerkas.ts bukaBerkas
# #11a §13 step 5 — ZIP score manifest extraction and round-trip preview.
rakit src/lib/partiturZip.ts partiturZip
# #10 — impor drill Pyware. `pyware` murni (pengurai, pratinjau, interpolasi)
# dan diimpor juga oleh `bukaBerkas.ts`; `pywareTulis` yang menulis ke basis
# data, dipisah supaya bundel pintu #7 tidak ikut menarik Dexie.
rakit src/lib/pyware.ts     pyware
rakit src/lib/pywareTulis.ts pywareTulis
rakit src/lib/simpanAnggota.ts simpanAnggota
# #8 — PIN pelatih tim (PBKDF2). Hash kosong = perilaku lama.
# #29 — Studio Intonasi & Ketuk Presisi: grafik kestabilan & peta kecenderungan
# nada, pelatih ketuk birama hening, dan kartu saku peta nada A6/A5.
rakit src/lib/intonasi.ts                intonasi
rakit src/lib/pelatihKetuk.ts            pelatihKetuk
rakit src/lib/petaNadaCetak.ts           petaNadaCetak
# #30 — estafet QR berantai (Base45, CRC32 per bingkai, deflate-raw) dan
# Web Share berkas.
rakit src/lib/estafetQr.ts               estafetQr
rakit src/lib/bagikanBerkas.ts           bagikanBerkas
# #31 — Mode Podium: pemilih Set/Huruf/Birama, count-in, plakat 40 m, setelan.
rakit src/lib/podium.ts                  podium
# #35 — isi sesi per ranah, blok paralel per seksi, pola sesi, neraca mingguan,
# dan cetakan A4 Jadwal (kalender tegak + lembar rencana minggu).
rakit src/lib/ranahSesi.ts               ranahSesi
rakit src/lib/jadwalCetak.ts             jadwalCetak
# #36 — Program Latsar (generator berfase) & Pemantau Syarat Pelantikan.
rakit src/lib/programLatsar.ts           programLatsar
# v2.8 — kehadiran berbasis rasio + impor CSV jawaban Google Form.
rakit src/lib/imporGForm.ts             imporGForm
# v2.13 — putusan danlat (izin/sakit/telat/pulang), pesan WA & balasan danlat.
rakit src/lib/putusanDanlat.ts          putusanDanlat
# v2.14 — kehadiran bersama: peran, daftar putih field, sidik, rencana kirim, alamat kembali Google.
rakit src/lib/kehadiranBersama.ts       kehadiranBersama
# v2.15.1 — pulihkan backup menggabungkan pengaturan (program latihan tidak lagi terhapus).
rakit src/lib/gabungPengaturan.ts       gabungPengaturan
# #34a — musim TC: H-Minus, gerbang kesiapan mundur, & titik hitung mundur terpadu.
rakit src/lib/manajemenMusim.ts          manajemenMusim
# v2.7.1 — roster pergantian musim: impor CSV cocok-nama, aksi massal, rekap roster.
rakit src/lib/rosterAnggota.ts           rosterAnggota
rakit src/lib/rosterCetak.ts            rosterCetak
# v2.10 — pindah musim: nonaktifkan anggota, saldo awal kas, berkas yatim, ambil dari arsip.
rakit src/lib/pindahMusim.ts             pindahMusim
rakit src/lib/namaBerkas.ts              namaBerkas
# v2.10.1 — rundown (tempel/Drive/berkas), sesi ganda, sambungan Google Drive & backup ke Drive.
rakit src/lib/rundown.ts                 rundown
rakit src/lib/gabungSesi.ts              gabungSesi
rakit src/lib/googleDrive.ts             googleDrive
rakit src/lib/backupDrive.ts             backupDrive
# v2.11 — Pacu v2: lewati, ubah menit, tambah, pindah, bawa, koreksi, usul potong, laporan.
rakit src/lib/pacu.ts                    pacu
# v2.11.2 — editor drill: "Masukkan semua" (ikut set sebelumnya / blok per section) & tempatkan beruntun.
rakit src/lib/tempatkanMassal.ts         tempatkanMassal
# v2.12 — Penyusun Display Latihan: 7 konsep, menyesuaikan jumlah hadir & lapangan.
rakit src/lib/penyusunDisplay.ts         penyusunDisplay
"$ESBUILD" src/lib/pinPelatih.ts --bundle --format=esm --platform=neutral \
  --outfile=/tmp/pinPelatih.mjs --log-level=warning \
  --define:__PIN_PELATIH_HASH__='""'
printf "  %-24s <- %s\n" "pinPelatih.mjs" "src/lib/pinPelatih.ts"
echo "== selesai =="
