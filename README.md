# SMU(A) Ittihadiah Tanjung Pagar — Landing Page

Landing page statik (HTML + CSS + JavaScript tulen, tanpa build step) untuk
SMU(A) Ittihadiah Tanjung Pagar, Ketereh, Kota Bharu.

**Laman langsung:** https://ittihadiahtanjungpagar.github.io/smu-ittihadiah-tanjung-pagar/

## Terbitan (GitHub Pages)

Laman dihoskan dengan GitHub Pages daripada cawangan `main` (folder akar).
Fail `.nojekyll` memastikan aset dihidangkan tanpa pemprosesan Jekyll.

```bash
git push origin main
```

Setiap `push` ke `main` mengemas kini laman dalam masa kira-kira satu minit.

## Penamaan rasmi

- **Nama penuh:** SMU(A) Ittihadiah Tanjung Pagar
- **Bentuk panjang:** Sekolah Menengah Agama (A) Ittihadiah Tanjung Pagar
- **Nama ringkas:** SMU(A) Ittihadiah

Ejaan rasmi dalam teks laman ialah *Ittihadiah*, tanpa awalan "Al-".
Bentuk *Madrasah Ittihadiah* dikekalkan dalam bahagian sejarah sebagai nama
asal sekolah (1957).

Lencana dalam header, footer dan ikon pelayar ialah lencana sekolah yang
diberikan pihak sekolah. Imej lencana itu sendiri menggunakan ejaan tersendiri
("SMU(A) AL-ITTIHADIAH") dan tidak diubah. Fail asal berlatar checkerboard
telah dibersihkan menjadi PNG berlatar lutsinar (`assets/img/logo-sekolah.png`).

## Struktur fail

```
index.html                     Halaman utama + kandungan
assets/css/styles.css          Design tokens, komponen, layout responsif
assets/js/main.js              Header, menu mudah alih, reveal, pautan aktif
assets/img/peta-ketereh.jpg    Peta statik + pin GPS sekolah (© OpenStreetMap contributors)
assets/img/sekolah-himpunan.jpg  Foto sebenar sekolah (versi 1400px & 640px)
assets/img/logo-sekolah.png    Lencana sekolah, latar lutsinar (600px)
assets/img/icon-192.png        Ikon pelayar
assets/img/apple-touch-icon.png  Ikon iOS (latar krim)
assets/img/og-cover.jpg        Imej pratonton pautan (1200×630)
design-system/smuaitp/MASTER.md  Rujukan visual & kandungan
.nojekyll                      Lumpuhkan pemprosesan Jekyll di GitHub Pages
```

## Cara jalankan

Buka `index.html` terus dalam pelayar, atau jalankan pelayan statik:

```bash
python -m http.server 4173
# http://localhost:4173/
```

Font dimuatkan dari Google Fonts (Cormorant Garamond, Plus Jakarta Sans, Amiri).
Jika tiada sambungan, pelayar menggunakan font fallback tempatan.

## Kandungan & ketepatan

Teks asas disusun daripada `Kajian_Profil_SMUA_Al_Ittihadiah_Tanjung_Pagar.docx`
(laporan kajian sumber awam bertarikh 20 November 2026). Maklumat sesi 2026 —
statistik warga sekolah, barisan pentadbir, peringkat persekolahan, peperiksaan,
ko-kurikulum, rumah sukan, Mahrajan Riadhi, pencapaian MASSAK dan takwim — telah
dikemas kini daripada maklumat rasmi yang diberikan pihak sekolah.

Hubungan rasmi daripada kepala surat sekolah: `smuaitp@gmail.com`,
`011-6573269` / `013-6573269`.

Pendaftaran Sesi 2027: pelajar baharu pada 29 Disember 2026, pelajar sedia ada
pada 30 Disember 2026. Tentatif dan lokasi dipaparkan dalam bahagian 07 Kemasukan.

Masih perlu disahkan dengan pihak sekolah:

- Kadar yuran terperinci.
- Saluran sumbangan rasmi yang sah.

## GPS sekolah

Koordinat **5.9587046, 102.2216151** diperoleh daripada pautan Google Maps
yang diberikan pihak sekolah: https://maps.app.goo.gl/V4wc6zFqbLZqBuCR9
Pin ini dilukis terus pada `assets/img/peta-ketereh.jpg` (data peta © OpenStreetMap
contributors) supaya kekal selari dengan imej walaupun imej dipangkas.

## Design ringkas

- **Arah visual:** editorial warisan — hijau hutan, emas pudar, krim, tipografi serif besar.
- **Aksesibiliti:** Lighthouse 100/100/100 (accessibility, best practices, SEO);
  menyokong `prefers-reduced-motion`, fokus keyboard, skip link, dan kontras ≥4.5:1.
- **Responsif:** diuji pada 375px, 768px, 1000px dan 1440px.
- **Peta:** imej statik digunakan (tiada iframe pihak ketiga) dengan atribusi
  OpenStreetMap dan pautan carian Google Maps.
