# Reka bentuk ringkas: kemas ayat + seksyen kemasukan

Tarikh: 2026-11-22

## Niat
Pemilik meluluskan cadangan: tukar ayat berbunyi AI/terlalu slogan kepada ayat fakta
terus, dan tambah seksyen kemasukan ringkas.

## Kandungan
- Ganti 9 tajuk/ayat slogan dengan ayat bernama benda: Tentang, Sejarah, DPRK,
  Kurikulum, Kehidupan, Kemudahan, Hubungi, hero lead, type moment, life intro.
- Buang "Sedia membantu", "menghidupkan seni Islam", "tanpa melepaskan asas".
- Tambah `<section id="kemasukan">` sebelum Hubungi (eyebrow 07, Hubungi jadi 08).
  Isi: peringkat pengajian (fakta sudah ada), cara bertanya (telefon), dan nota
  bahawa yuran/tarikh/dokumen belum disahkan dalam sumber awam.
- Tambah pautan "Kemasukan" pada nav utama dan footer. Nav jadi 8 item.

## Bukan matlamat
- Menambah syarat, yuran, tarikh, dokumen, atau nombor baharu. Tiada fakta direka.
- Menukar warna, fon, susunan seksyen sedia ada, atau data hubungan.

## Kekangan
- Ayat mesti guna fakta daripada laporan kajian dan laman sedia ada sahaja.
- Tiada em dash / en dash dalam ayat baharu kecuali julat tarikh sumber.
- Lighthouse kekal 100/100/100, tiada overflow 320–1440.
- Perubahan `.chip-list li` dalam working tree kekal tidak disentuh.

## Pendekatan
Ayat ditulis semula terus; tiada pilihan lain kerana pemilik sudah beri YA.
Seksyen kemasukan diletak sebelum Hubungi supaya pembaca jumpa sebelum bertanya.
Nav 8 item melebihi panduan 7, tapi mengikut keputusan pemilik untuk
mengekalkan Sejarah dan Kemudahan dalam nav.
