# Master Design System — SMU(A) Al-Ittihadiah Tanjung Pagar

Sumber tunggal untuk keputusan visual laman. Semua nilai tersedia sebagai CSS
custom properties dalam `assets/css/styles.css`.

## 1. Prinsip

- **Editorial warisan, bukan korporat tebal.** Ruang lapang, garis halus emas,
  hierarki tipografi yang jelas, tiada bayang berlebihan.
- **Hormat pada kandungan.** Fakta sejarah dan maklumat yang belum disahkan
  dinyatakan dengan terus terang, bukan disembunyikan.
- **Nama konsisten.** Guna *SMU(A) Al-Ittihadiah Tanjung Pagar* (ringkas) atau
  *Sekolah Menengah Agama (A) Al-Ittihadiah Tanjung Pagar* (penuh). *Madrasah
  Al-Ittihadiah* hanya untuk rujukan sejarah 1957.
- **Senyap pada pergerakan.** Entrance sekali semasa load pada hero sahaja; tiada
  reveal skrol, animasi auto-putar, parallax atau emoji sebagai ikon.

## 2. Warna

| Peranan | Token | Hex | Nota |
|---|---|---|---|
| Latar utama | `--ivory` | `#FAF6EC` | Krim hangat |
| Latar alternatif | `--cream` | `#F3EDDF` | Bahagian berbeza nada |
| Permukaan kad | `--paper` | `#FFFDF7` | Kad kurikulum |
| Teks utama | `--ink` | `#12211A` | 15.5:1 pada ivory |
| Teks sekunder | `--muted` | `#3E5046` | 7.97:1 pada ivory, 7.37:1 pada cream |
| Hijau utama | `--green` | `#0E3F2F` | Butang, tajuk, garis |
| Hijau dalam | `--green-900` | `#082B20` | Bahagian DPRK, hubungi, footer |
| Emas (hiasan) | `--gold` | `#C09A4E` | Garis, dot, nombor besar — **bukan teks kecil** |
| Emas (teks atas gelap) | `--gold-soft` | `#E4C98F` | 7.4:1 pada hijau |
| Emas (teks atas cerah) | `--gold-deep` | `#7A5A16` | 5.9:1 pada ivory |

Peraturan: emas `#C09A4E` hanya untuk elemen hiasan. Teks emas pada latar
cerah mesti guna `--gold-deep`.

## 3. Tipografi

- Papa: **Plus Jakarta Sans** (300–700)
- Tajuk: **Cormorant Garamond** (400/500/600, italic untuk penekanan)
- Arab: **Amiri** (700)
- Skala tajuk: `clamp(2.15rem, 4.1vw, 3.5rem)` untuk `h2`;
  hero `clamp(2.55rem, 5.8vw, 4.75rem)`.
- `text-wrap: balance` pada tajuk untuk elak baris yatim.
- Eyebrow: 0.78rem, uppercase, `letter-spacing:.17em`, didahului nombor `01`–`07`.
- Lantai saiz label fungsi: 0.75rem (12px). Teks badan 16px ke atas.

## 4. Ruang & grid

- Lebar kandungan: `min(1280px, 100% - 2 × --gutter)`.
- `--gutter: clamp(1.25rem, 5vw, 5rem)`.
- Padding seksyen: `clamp(4.5rem, 9vw, 8rem)`.
- Ikon: 24px (inline SVG sprite, stroke 1.55, bulat).
- Radius: 3px secara am; lengkung arch hanya pada visual hero.

## 5. Komponen utama

- **Header** — melekat, menjadi krim kabur selepas 24px skrol; butang utama hanya
  muncul selepas hero dilalui. Tanpa JS, pautan nav kekal boleh dicapai.
- **Hero** — dua lajur; panel arch dengan motif bintang lapan dan cop "1957".
- **Bar fakta** — empat nombor (1957, 1959, 170+, 07/10); 2×2 pada mudah alih.
- **Timeline** — garis menegak, titik emas, tahun dalam serif.
- **Kad** — garis atas berwarna, chip mata pelajaran, hover naik 3px.
- **Nota sumber** — garis kiri emas; nota inline dipendekkan, butiran penuh disatukan
  dalam satu "Nota pengesahan" di footer.
- **Peta** — imej statik dengan pin tepat di GPS sekolah (5.9587046, 102.2216151),
  label koordinat, atribusi OSM, pautan terus ke Google Maps.
- **Foto sekolah** — gambar sebenar (himpunan murid dan guru) dalam bingkai 16/9
  di seksyen Kehidupan; versi 1400px dan 640px daripada pihak sekolah.
  Tiada foto stok atau imej rekaan.

## 6. Anti-pattern

- Jangan guna emoji sebagai ikon navigasi.
- Jangan letak teks emas `#C09A4E` pada latar cerah.
- Jangan menjadikan motif geometri sebagai foto sekolah; ia
  dilabelkan sebagai ilustrasi dalam `figcaption`.
- Jangan padam nota "perlu pengesahan" tanpa keesahan bertulis sekolah/YIK.
- Jangan guna peta sebagai bukti alamat rasmi.

## 7. Semakan sebelum hantar

- [ ] Kontras teks ≥4.5:1 (Lighthouse accessibility = 100).
- [ ] `prefers-reduced-motion` disokong; tiada kandungan tersembunyi tanpa JS.
- [ ] Diuji 375 / 768 / 1000 / 1440px; tiada skrol mendatar.
- [ ] Fokus keyboard kelihatan pada semua pautan dan butang.
- [ ] Semua butiran "perlu pengesahan" masih ada selepas kemas kini kandungan.
