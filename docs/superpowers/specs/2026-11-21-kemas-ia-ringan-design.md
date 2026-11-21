# Reka bentuk ringkas: kemas IA laman (3 pembetulan ringan)

Tarikh: 2026-11-21

## Niat
Selepas semakan reka bentuk dan susunan maklumat, baiki tiga titik yang mengganggu
perjalanan ibu bapa prospek tanpa mengubah identiti visual hijau/emas/krim,
tipografi, atau struktur seksyen 01–07.

## Matlamat
- Setiap seksyen boleh dicapai dari navigasi.
- Ibu bapa yang sudah yakin boleh terus menelefon dari skrin pertama.
- Fasiliti sekolah tidak bercampur dengan permintaan sumbangan.

## Bukan matlamat
- Menukar warna, fon, motiff, atau susunan seksyen 01–07.
- Mengubah fakta sekolah (tarikh, DPRK, telefon, GPS, alamat, poskod).
- Menjana semula gate tasteskill (masih OPEN, rounds_used_up).

## Kekangan
- `index.html` kini mengandungi crest rasmi, canonical domain, OG/Twitter card,
  dan data struktur — semuanya mesti kekal.
- Satu perubahan CSS chip dari sesi lepas masih belum di-commit; tidak saya sentuh.
- Telefon dan poskod ialah fakta daripada brief dan telah di-waive dalam gate.

## Pendekatan yang dipilih
Pendekatan "3 pembetulan ringan" (dipilih oleh pemilik projek).
Alternatif lain — susun semula IA mendalam (gabung Sejarah ke Tentang, susun
semula seksyen) — ditolak kerana mengubah struktur yang sudah stabil.
Laporan sahaja ditolak kerana pemilik mahu pembetulan dibuat.

## Perubahan
1. **Navigasi** — tambah `Sejarah` (#sejarah) dan `Kemudahan` (#kemudahan)
   pada `.primary-nav ul`, menjadikan 7 pautan. Kekalkan gaya sedia ada;
   jika melimpah di 1440px, kecilkan `gap` nav sahaja.
2. **Hero** — butang sekunder "Hubungi kami" (#hubungi) ditukar kepada
   "Hubungi 011-6573 2699" dengan `href="tel:+601165732699"`.
   Butang utama "Kenali sekolah" kekal. Bilangan CTA hero kekal dua.
3. **Fasiliti vs sokongan** — `<aside class="support-card">` dipindahkan dari
   seksyen 06 ke footer (sebagai nota ringkas "Sokongan & sumbangan" dengan
   pautan ke #hubungi). Seksyen 06 ditukar tajuknya kepada "Kemudahan sekolah",
   `.facility-grid` jadi satu lajur. Nota status "Sila sahkan status semasa"
   dikekalkan bersama kandungan sokongan.

## Diserahkan kepada pelaksana
- Cara tepat menggayakan nota sokongan di footer (guna token sedia ada).
- Samada label nav "Kemudahan" dipendekkan lagi jika 7 pautan terlalu padat.
- Verifikasi: Lighthouse, tiada overflow 320–1440, tiada console error.
