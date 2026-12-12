# Development Guide

## Lihat laman

Buka `index.html` dalam Chrome/Edge. Atau jalankan pelayan statik:

```
cd "C:\Users\user\Desktop\New folder (3)\projek web\smu-ittihadiah-tanjung-pagar"
python -m http.server 4173
```

Nota: `python` pada komputer ini mungkin alias Store yang rosak. Boleh guna Node `npx serve` atau buka terus fail.

## Fail untuk arahan biasa

| Arahan | Fail |
|---|---|
|Tukar warna/font/reka bentuk|`assets/css/styles.css:39-69`, `design-system/smuaitp/MASTER.md`|
|Tukar teks sekolah|`index.html`, `README.md:62-75`|
|Baiki paparan telefon|`styles.css:1339-1549`, `main.js:15`|
|Tambah seksyen|`index.html`, nav `100-110`, footer `672-684`, `tests/copy-admissions-check.ps1:20`|
|Tambah PDF|Letak di `assets/pdf/`, pautan dari `index.html`|
|Laporan/notifikasi|Tiada sistem sedia ada; perlu reka bentuk baru|

## Ujian

```
powershell -ExecutionPolicy Bypass -File tests\ia-check.ps1
powershell -ExecutionPolicy Bypass -File tests\copy-admissions-check.ps1
```

`protected-wip-check.ps1` menguji perubahan lama yang tidak committed; gagal pada clean tree.

## Git

Branch `main` = production. Kerja baru guna branch `development`. Tiada push tanpa kebenaran. Jika ada perubahan database, saya minta backup dan rollback dulu.

## Penamaan

Ejaan rasmi: **Ittihadiah** tanpa "Al-". "Madrasah Ittihadiah" hanya dalam sejarah 1957.
