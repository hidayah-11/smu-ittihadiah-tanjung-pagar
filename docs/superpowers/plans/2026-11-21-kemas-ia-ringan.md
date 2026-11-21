# Kemas IA Laman — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Baiki tiga titik IA — pautan nav untuk Sejarah/Kemudahan, talian terus di hero, dan pisahkan fasiliti daripada sokongan — tanpa mengubah identiti visual atau fakta sekolah.

**Architecture:** Laman statik satu fail: `index.html` untuk struktur dan kandungan, `assets/css/styles.css` untuk gaya, `assets/js/main.js` untuk interaksi. Tiada build step, tiada framework, tiada test runner. Verifikasi menggunakan semakan teks, Lighthouse melalui browser tool, dan screenshots headless.

**Tech Stack:** HTML5, CSS custom properties, JavaScript vanilla, Google/self-hosted font sudah terpasang.

**Spec:** `docs/superpowers/specs/2026-11-21-kemas-ia-ringan-design.md`

## Global Constraints

- Jangan sentuh crest rasmi, canonical, og/twitter card, favicon, atau blok JSON-LD dalam `index.html` (baris 6–56).
- Jangan ubah fakta: 1957, status rintis DPRK, `011-6573 2699`, GPS `5.9587046, 102.2216151`, alamat, poskod `16450`.
- Jangan sentuh perubahan CSS `.chip-list li` yang belum di-commit (working tree semasa).
- Jangan re-arm atau jalankan semula gate tasteskill (status OPEN, rounds_used_up).
- Lighthouse mesti kekal 100/100/100; tiada console error; tiada skrol mendatar 320–1440px.
- Bilangan CTA di hero mesti kekal dua.

## Review Focus

- Tujuh pautan nav di desktop 1440 mesti muat dalam satu baris tanpa melimpah — diuji dengan screenshot 1440 dan semakan `scrollWidth <= clientWidth` pada Task 1.
- Menu penuh skrin telefon dengan tujuh baris + blok telefon mesti boleh discroll dan tidak terpotong di 390/320 — diuji dengan screenshot 390 pada Task 1.
- Butang telefon hero mesti ada `href="tel:+601165732699"` dan nama boleh diakses sepadan dengan label — diuji dengan semakan teks + Lighthouse a11y pada Task 2.
- Nota sokongan di footer mesti mengekalkan frasa "Sila sahkan status semasa" dan pautan ke `#hubungi` — diuji dengan semakan teks pada Task 3.
- Seksyen 06 satu lajur tidak boleh nampak kosong; tajuk kekal di atas — diuji dengan screenshot 1440/390 pada Task 3.

---

### Task 1: Pautan nav untuk seksyen yatim

**Files:**
- Modify: `index.html:100-107` (blok `.primary-nav ul`)

**Interfaces:**
- Consumes: struktur nav sedia ada dengan 5 `<li>`.
- Produces: nav dengan 7 `<li>`, termasuk `href="#sejarah"` dan `href="#kemudahan"`.

- [ ] **Step 1: Sahkan keadaan asas**

Run: `Select-String -Path index.html -Pattern 'href="#sejarah"|href="#kemudahan"'`
Expected: tiada hasil dalam blok nav utama (kedua-duanya hanya di footer/seksyen).

- [ ] **Step 2: Tambah dua pautan pada nav utama**

Dalam `.primary-nav ul`, letak `<li><a href="#sejarah">Sejarah</a></li>` selepas "Tentang", dan `<li><a href="#kemudahan">Kemudahan</a></li>` selepas "Kehidupan". Kekalkan susunan mengikut susunan seksyen 01–07. Jangan ubah gaya CSS melainkan melimpah.

- [ ] **Step 3: Sahkan pautan wujud dan nav muat pada desktop + telefon**

Run: `Select-String -Path index.html -Pattern 'href="#sejarah"|href="#kemudahan"'`
Expected: dua hasil dalam blok nav utama (baris ~100–108).
Run: `impeccable.cmd shot http://127.0.0.1:4173/index.html --viewport 1440x900,390x844 --full --out <temp>/nav`
Expected: kedua-dua screenshot menunjukkan tujuh pautan; tiada teks terpotong; tiada skrol mendatar.

- [ ] **Step 4: Commit**

```bash
git add index.html
git commit -m "feat: add Sejarah and Kemudahan links to main nav"
```

### Task 2: Butang talian terus di hero

**Files:**
- Modify: `index.html` — blok `.hero-actions` (sekitar baris 145)

**Interfaces:**
- Consumes: butang sekunder `<a class="btn btn-ghost" href="#hubungi">Hubungi kami</a>`.
- Produces: butang sekunder dengan `href="tel:+601165732699"` dan label "Hubungi 011-6573 2699". Butang utama tidak berubah.

- [ ] **Step 1: Sahkan keadaan asas**

Run: `Select-String -Path index.html -Pattern 'btn-ghost.*#hubungi|Hubungi kami'`
Expected: satu hasil dalam `.hero-actions`.

- [ ] **Step 2: Tukar butang sekunder**

Tukar `<a class="btn btn-ghost" href="#hubungi">Hubungi kami</a>` kepada:
`<a class="btn btn-ghost" href="tel:+601165732699">Hubungi 011-6573 2699</a>`
Jangan tambah butang ketiga.

- [ ] **Step 3: Sahkan aksesibiliti dan bilangan CTA**

Run: `Select-String -Path index.html -Pattern 'tel:\+601165732699|class="btn' | Select-Object -First 10`
Expected: satu `tel:` dalam hero; dua `.btn` dalam `.hero-actions`.
Run: Lighthouse pada `http://127.0.0.1:4173/index.html`.
Expected: Accessibility 100, tiada failure, console kosong.

- [ ] **Step 4: Commit**

```bash
git add index.html
git commit -m "feat: make hero secondary action a direct school phone link"
```

### Task 3: Pisahkan fasiliti daripada sokongan

**Files:**
- Modify: `index.html` — seksyen `#kemudahan` (sekitar 510–543) dan footer (sekitar 660–680)
- Modify: `assets/css/styles.css` — `.facility-grid`, tambah `.support-note`

**Interfaces:**
- Consumes: `<aside class="support-card">` dengan kandungan derma dan `<p class="status-pill">` berisi "Sila sahkan status semasa".
- Produces: seksyen 06 dengan tajuk "Kemudahan sekolah" dan satu lajur; nota `.support-note` di footer dengan frasa "Sila sahkan status semasa" dan pautan ke `#hubungi`.

- [ ] **Step 1: Sahkan keadaan asas**

Run: `Select-String -Path index.html -Pattern 'support-card|Sila sahkan status semasa|Kemudahan &amp; sokongan'`
Expected: `support-card` dan frasa status berada dalam `#kemudahan`; footer tiada nota sokongan.

- [ ] **Step 2: Alihkan kandungan sokongan ke footer**

Padam `<aside class="support-card">...</aside>` dari `#kemudahan`. Di footer, sebelum atau selepas `.footer-disclaimer`, tambah nota ringkas:
`<p class="support-note">Sokongan &amp; sumbangan. Sila sahkan status semasa dan saluran rasmi dengan pihak sekolah. <a href="#hubungi">Hubungi pihak sekolah</a></p>`
Kekalkan frasa "Sila sahkan status semasa" tepat seperti di atas.

- [ ] **Step 3: Kemas seksyen 06**

Tukar tajuk `Kemudahan &amp; sokongan` → `Kemudahan sekolah`. Dalam CSS, tukar `.facility-grid` kepada satu lajur (`grid-template-columns: 1fr`) dan beri `max-width` pada lajur kandungan supaya senarai tidak terlalu lebar. Tambah gaya `.support-note` menggunakan token sedia ada (`--line-light`, `--gold-soft`, saiz `.75rem`), tanpa warna atau radius baharu.

- [ ] **Step 4: Sahkan struktur dan visual**

Run: `Select-String -Path index.html -Pattern 'support-card|support-note|Sila sahkan status semasa|Kemudahan sekolah'`
Expected: tiada `support-card`; `support-note` dan frasa status ada di footer; tajuk baharu ada di seksyen 06.
Run: `impeccable.cmd shot http://127.0.0.1:4173/index.html --viewport 1440x900,390x844 --full --out <temp>/facility`
Expected: seksyen 06 tidak kosong; nota footer kelihatan; tiada overflow.
Run: Lighthouse.
Expected: 100/100/100, tiada console error.

- [ ] **Step 5: Commit**

```bash
git add index.html assets/css/styles.css
git commit -m "refactor: separate school facilities from support note"
```

### Task 4: Verifikasi akhir keseluruhan

**Files:** tiada (semakan sahaja)

- [ ] **Step 1: Lighthouse dan console**

Run: Lighthouse pada `http://127.0.0.1:4173/index.html` + baca console error.
Expected: 100/100/100, failures kosong, console kosong.

- [ ] **Step 2: Prestasi dan layout**

Run: `perf.mjs index.html --profile .taste-skill/chrome-perf-final`
Expected: 0 FAIL (WARN font dibenarkan).
Run: screenshot 320, 375, 768, 1440.
Expected: tiada skrol mendatar, tiada teks terpotong, nav dan hero butang kelihatan.

- [ ] **Step 3: Keadaan repo**

Run: `git status --short`
Expected: working tree bersih kecuali perubahan `.chip-list li` yang sengaja tidak disentuh (jika masih belum di-commit).
