/**
 * Rencana/metadata kurikulum Battery C.1 dan indikator progres.
 *
 * Data ini mendefinisikan target serta gerbang yang direncanakan; tidak
 * menyimpan presensi, setoran, hasil tes, atau kelulusan peserta. Tautan
 * preset yang dicantumkan adalah usulan pemetaan, bukan ekuivalensi tervalidasi.
 */

export type StatusVerifikasiKurikulum = 'perlu_verifikasi'
export type StatusRencanaKurikulum = 'direncanakan'
export type StatusKelulusanE2 = 'belum_dinilai' | 'lulus' | 'belum_lulus'

export interface RubrikC1Rencana {
  status: StatusVerifikasiKurikulum
  acuan: string
  ukuranTuntas: string
  catatan: string
}

export interface ModulC1Rencana {
  id: string
  nama: string
  tempoL1: number
  tempoL2: number
  tempoL3: number
  presetTerkait: readonly string[]
  statusMappingPreset: StatusVerifikasiKurikulum
  sourceRef: readonly string[]
  rubrik: RubrikC1Rencana
  status: StatusRencanaKurikulum
}

const SUMBER_C1 = [
  'Kurikulum Battery v1.2 §C.1/E.2',
  'Lembar Pengantar v2',
] as const

const RUBRIK_C1_RENCANA: RubrikC1Rencana = {
  status: 'perlu_verifikasi',
  acuan: 'Rubrik keluarga C.1/E.2 + Lembar Pengantar v2',
  ukuranTuntas:
    'Rencana metrik C.1: satu sel pemain×kategori tuntas setelah materi dimainkan pada instrumen di tempo L1.',
  catatan:
    'Kriteria teknik, bukti bersih, dan penilai per keluarga perlu diverifikasi; pemetaan preset bukan ekuivalensi.',
}

/** Enam keluarga pemanasan C.1. Tidak satu pun mengubah preset yang sudah ada. */
export const REGISTRI_C1 = [
  {
    id: 'c1-legato-8s-accent-tap',
    nama: 'Legato 8s + Accent Tap',
    tempoL1: 90,
    tempoL2: 144,
    tempoL3: 180,
    presetTerkait: ['delapan-satu-tangan', 'aksen-bergeser'],
    statusMappingPreset: 'perlu_verifikasi',
    sourceRef: SUMBER_C1,
    rubrik: RUBRIK_C1_RENCANA,
    status: 'direncanakan',
  },
  {
    id: 'c1-doubles-diddle',
    nama: 'Doubles / Diddle',
    tempoL1: 90,
    tempoL2: 116,
    tempoL3: 150,
    presetTerkait: ['triplet-diddle'],
    statusMappingPreset: 'perlu_verifikasi',
    sourceRef: SUMBER_C1,
    rubrik: RUBRIK_C1_RENCANA,
    status: 'direncanakan',
  },
  {
    id: 'c1-paradiddle',
    nama: 'Paradiddle',
    tempoL1: 90,
    tempoL2: 142,
    tempoL3: 180,
    presetTerkait: [],
    statusMappingPreset: 'perlu_verifikasi',
    sourceRef: SUMBER_C1,
    rubrik: RUBRIK_C1_RENCANA,
    status: 'direncanakan',
  },
  {
    id: 'c1-triplet-roll',
    nama: 'Triplet Roll',
    tempoL1: 100,
    tempoL2: 144,
    tempoL3: 180,
    presetTerkait: ['triplet-diddle'],
    statusMappingPreset: 'perlu_verifikasi',
    sourceRef: SUMBER_C1,
    rubrik: RUBRIK_C1_RENCANA,
    status: 'direncanakan',
  },
  {
    id: 'c1-flam-accent-tap',
    nama: 'Flam Accent Tap',
    tempoL1: 80,
    tempoL2: 120,
    tempoL3: 150,
    presetTerkait: [],
    statusMappingPreset: 'perlu_verifikasi',
    sourceRef: SUMBER_C1,
    rubrik: RUBRIK_C1_RENCANA,
    status: 'direncanakan',
  },
  {
    id: 'c1-timing-check-pattern',
    nama: 'Timing / Check Pattern',
    tempoL1: 80,
    tempoL2: 120,
    tempoL3: 160,
    presetTerkait: ['grid-4-2-1'],
    statusMappingPreset: 'perlu_verifikasi',
    sourceRef: SUMBER_C1,
    rubrik: RUBRIK_C1_RENCANA,
    status: 'direncanakan',
  },
] as const satisfies readonly ModulC1Rencana[]

/** Target denominator dan paparan; nilai awal E.2 tidak menyatakan hasil peserta. */
export const DENOMINATOR_TARGET_BATTERY = {
  e1: {
    pemain: 7,
    itemPad: 5,
    totalSel: 35,
    targetCakupanPersen: 100,
    nilaiLulusMinimum: 3,
    jumlahPenilai: 2,
    tempoBpmL1L5: [100, 80, 80, 100, 100],
  },
  mp101: {
    cakupanMateri: {
      nomorTercakup: 8,
      totalNomor: 11,
      targetPersen: 72.7,
      rentangNomor: '#1–#8',
    },
    progresPemainL1: {
      pemain: 7,
      nomor: 8,
      totalSel: 56,
      rentangTargetSelTuntas: [41, 42],
      harusPadaInstrumen: true,
      tempo: 'L1',
    },
  },
  c1: {
    pemain: 7,
    kategoriPemanasan: 6,
    totalSel: 42,
    minimumSelTuntas: 31,
    targetPersenMinimum: 73.8,
    tempo: 'L1',
  },
  level2: {
    paketFondasiDikenalkan: 1,
    totalPaketMusim: 6,
    targetPersenPaparan: [20, 25],
    tempoTargetRatio: 0.8,
    doronganTempoPada: ['#1', '#3A'],
    status: 'paparan_fondasi_bukan_kelulusan_paket',
  },
  e2: {
    jenis: 'status_kelulusan',
    statusAwal: 'belum_dinilai',
    persentase: null,
  },
} as const

/**
 * Denominator terpisah per metrik. Persentase cakupan materi, progres sel
 * pemain, paparan fondasi Level 2, dan status E.2 tidak saling menggantikan.
 */
export function denominatorE1(): number {
  const { pemain, itemPad } = DENOMINATOR_TARGET_BATTERY.e1
  return pemain * itemPad
}

export function denominatorCakupanMP101(): number {
  return DENOMINATOR_TARGET_BATTERY.mp101.cakupanMateri.totalNomor
}

export function denominatorProgresMP101L1(): number {
  const { pemain, nomor } = DENOMINATOR_TARGET_BATTERY.mp101.progresPemainL1
  return pemain * nomor
}

export function denominatorProgresC1L1(): number {
  const { pemain, kategoriPemanasan } = DENOMINATOR_TARGET_BATTERY.c1
  return pemain * kategoriPemanasan
}

export function denominatorPaketMusimLevel2(): number {
  return DENOMINATOR_TARGET_BATTERY.level2.totalPaketMusim
}

/**
 * Aturan kerja yang direncanakan. Gerbang ini hanya mengevaluasi masukan;
 * fungsi tidak merekam siapa yang sudah melakukan atau lulus latihan.
 */
export const ATURAN_KURIKULUM_BATTERY = {
  status: 'direncanakan',
  kenaikanTempo: {
    repetisiBersihMin: 2,
    kenaikanBpm: 5,
    bersihHarusBerturutTurut: true,
  },
  gerbangPengantar3BKe4A: {
    latihanPrasyarat: 'pengantar-3b',
    tempoBpm: 80,
    repetisiBersihMin: 2,
    latihanBerikutnya: 'pengantar-4a',
  },
  gerbangMarkTime: {
    tahapAwal: 'statis',
    repetisiBersihMin: 2,
    tahapBerikutnya: 'mark-time',
  },
  duetBass: {
    bass1: { ukuran: '16/18-inch', register: 'high' },
    bass2: { ukuran: '20/22-inch', register: 'low' },
    progresi: ['unison-check', '2s/4s-dengan-brint', 'lepas-brint-bertahap'],
    tempoAwalSplitMaksimumBpm: 80,
    targetL1Bpm: 90,
    larangan: 'Jangan memaksakan partitur split 4–5 bass pada line 2 bass.',
  },
  tempoMP101: {
    nomor2TempoResmiBpm: 80,
    pekan6TargetKonsolidasiStretchRencanaBpm: 90,
  },
  gripBattery: 'matched-grip',
  t0Safety: {
    pesertaDasar: 2,
    penggantiHanyaJikaT0Memerlukan: true,
    penggantiDiLuarKelompokDasar: true,
  },
  scoreMP101: {
    status: 'perlu_verifikasi_tautan_salinan_vic_firth_mp101',
    jangkarSementara: 'Rubrik keluarga C.1/E.2 + Lembar Pengantar v2',
  },
  hakCiptaDiddles: {
    status: 'referensi_visual_internal_pelatih_aspel_saja',
    sistemSuplemenPekan4: [2, 5, 6, 7, 8],
    larangan: 'Jangan menyalin notasi berhak cipta ke kode/aplikasi DrillKit.',
  },
  cadence: {
    status: 'backlog_pasca_rilis_lagu_1_pasca_mba_show',
    bolehDibuatSebelum9Februari2027: false,
  },
} as const

export type RasioCakupanMateri = {
  jenis: 'cakupan_materi'
  jumlahMateri: number
  totalMateri: number
  persen: number
}

export type RasioSelPemain = {
  jenis: 'sel_pemain'
  selTuntas: number
  totalSel: number
  persen: number
}

function hitungPersen(pembilang: number, penyebut: number): number {
  if (
    !Number.isInteger(pembilang) ||
    !Number.isInteger(penyebut) ||
    penyebut <= 0 ||
    pembilang < 0 ||
    pembilang > penyebut
  ) {
    throw new RangeError('Pembilang/penyebut harus bilangan bulat valid dan 0 ≤ pembilang ≤ penyebut.')
  }
  return Math.round((pembilang / penyebut) * 1000) / 10
}

/** Persentase cakupan nomor/materi; bukan persentase sel pemain tuntas. */
export function hitungCakupanMateri(jumlahMateri: number, totalMateri: number): RasioCakupanMateri {
  return {
    jenis: 'cakupan_materi',
    jumlahMateri,
    totalMateri,
    persen: hitungPersen(jumlahMateri, totalMateri),
  }
}

/** Persentase sel pemain×materi tuntas; bukan persentase cakupan nomor. */
export function hitungSelPemainTuntas(selTuntas: number, totalSel: number): RasioSelPemain {
  return {
    jenis: 'sel_pemain',
    selTuntas,
    totalSel,
    persen: hitungPersen(selTuntas, totalSel),
  }
}

/**
 * Gerak tempo rencana: harus ada dua repetisi bersih berturut-turut, kemudian
 * naik 5 BPM tanpa melampaui target. Ini bukan catatan hasil/setoran.
 */
export function tempoBerikutnya(
  bpmSaatIni: number,
  repetisiBersihBerturutTurut: number,
  targetBpm: number,
): number {
  if (
    !Number.isFinite(bpmSaatIni) ||
    !Number.isInteger(repetisiBersihBerturutTurut) ||
    repetisiBersihBerturutTurut < 0 ||
    !Number.isFinite(targetBpm)
  ) {
    throw new RangeError('Masukan tempo dan jumlah repetisi bersih tidak valid.')
  }
  if (
    repetisiBersihBerturutTurut < ATURAN_KURIKULUM_BATTERY.kenaikanTempo.repetisiBersihMin ||
    bpmSaatIni >= targetBpm
  ) {
    return bpmSaatIni
  }
  return Math.min(bpmSaatIni + ATURAN_KURIKULUM_BATTERY.kenaikanTempo.kenaikanBpm, targetBpm)
}

/** Gate Pengantar 3B: dua repetisi bersih tepat pada 80 BPM sebelum Pengantar 4A. */
export function bolehLanjutKePengantar4A(tempoBersihBpm: number, repetisiBersihBerturutTurut: number): boolean {
  return (
    tempoBersihBpm === ATURAN_KURIKULUM_BATTERY.gerbangPengantar3BKe4A.tempoBpm &&
    repetisiBersihBerturutTurut >= ATURAN_KURIKULUM_BATTERY.gerbangPengantar3BKe4A.repetisiBersihMin
  )
}

/** Gate mark time: beralih dari statis hanya sesudah dua repetisi bersih. */
export function bolehMulaiMarkTime(repetisiStatisBersihBerturutTurut: number): boolean {
  return (
    Number.isInteger(repetisiStatisBersihBerturutTurut) &&
    repetisiStatisBersihBerturutTurut >= ATURAN_KURIKULUM_BATTERY.gerbangMarkTime.repetisiBersihMin
  )
}

/** Status kelulusan E.2 tidak dihitung sebagai persentase; kosong berarti belum dinilai. */
export function statusKelulusanE2(
  hasil?: { tesResmi?: boolean; lulus?: boolean } | null,
): StatusKelulusanE2 {
  if (hasil?.tesResmi !== true || typeof hasil.lulus !== 'boolean') return 'belum_dinilai'
  return hasil.lulus ? 'lulus' : 'belum_lulus'
}
