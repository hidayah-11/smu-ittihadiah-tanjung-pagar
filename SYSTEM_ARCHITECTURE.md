# System Architecture

Satu laman statik dimuat oleh pelayar. Tiada server aplikasi, database, pengguna, atau API.

```
index.html
 ├─ header → nav, CTA telefon, butang menu
 ├─ main   → 8 seksyen kandungan
 ├─ footer → pautan, nota pengesahan, tahun dinamik
 └─ main.js → skrol, menu, IntersectionObserver, active nav

styles.css
 ├─ @font-face (4 woff2 tempatan)
 ├─ design tokens (:root)
 ├─ komponen
 └─ breakpoint 1080/980/760/560/400 px
```

## Data

Tiada input pengguna. Data dinamik: tahun semasa (`#year`), kelas `is-scrolled`, `past-hero`, `nav-open`, `is-active`.

## Integrasi luar

Tel, mailto, pautan sumber, Google Maps. Semua `_blank` ada `rel="noopener"`. Tiada analytics, cookie, tracker, atau `fetch()`.

## Keselamatan

Tiada input pengguna → risiko injection rendah. Tiada rahsia dalam repo. Boleh tambah `noreferrer` pada pautan Maps dan CSP pada masa depan.

## Deployment

GitHub Pages dari `main`. `.nojekyll` disertakan. URL dalam canonical/og/JSON-LD ditetapkan secara tetap.
