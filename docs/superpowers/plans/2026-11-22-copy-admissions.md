# Kemas ayat + seksyen kemasukan — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Tukar ayat slogan kepada ayat fakta dan tambah seksyen kemasukan tanpa fakta rekaan.

**Architecture:** Satu fail HTML, satu fail CSS. Ujian string-level guna PowerShell. Tiada build step.

**Tech Stack:** HTML5, CSS, JavaScript vanilla.

**Spec:** `docs/superpowers/specs/2026-11-22-copy-admissions-design.md`

## Global Constraints

- Tiada fakta, tarikh, yuran, dokumen atau nombor baharu.
- Tiada em dash / en dash dalam ayat baharu kecuali julat tarikh sumber.
- Lighthouse 100/100/100, tiada overflow 320–1440.
- Perubahan `.chip-list li` dalam working tree kekal tidak disentuh.

## Review Focus

- Seksyen kemasukan mesti ada nota "belum disahkan" supaya pembaca tidak sangka syarat ada.
- Nav 8 item mesti masih muat di 1440 dan menu 390 masih scroll.
- Tiada ayat lama slogan tertinggal.
- Pautan kemasukan di nav dan footer mesti ke `#kemasukan` yang wujud.
- Kenaikan nombor eyebrow Hubungi 07→08 mesti konsisten dengan id seksyen.

---

### Task 1: Ujian untuk ayat dan seksyen baharu

**Files:**
- Create: `tests/copy-admissions-check.ps1`

**Interfaces:**
- Produces: ujian yang gagal sebelum perubahan HTML.

- [ ] **Step 1: Tulis ujian**

Assert: `id="kemasukan"` wujud; `href="#kemasukan"` ada dalam nav dan footer;
ayat "Sedia membantu" dan "menghidupkan seni Islam" tiada; tajuk
"Hubungi pihak sekolah." wujud; frasa "belum disahkan" ada dalam `#kemasukan`.

- [ ] **Step 2: Jalankan, sahkan FAIL**

Run: `powershell -ExecutionPolicy Bypass -File tests/copy-admissions-check.ps1`
Expected: FAIL pada semua assertion.

- [ ] **Step 3: Commit ujian**

```bash
git add tests/copy-admissions-check.ps1
git commit -m "test: copy rewrite and admissions section"
```

### Task 2: Tulis semula ayat

**Files:**
- Modify: `index.html`

**Interfaces:**
- Consumes: ujian Task 1.
- Produces: ayat baru; tiada fakta baru.

- [ ] **Step 1: Ganti ayat mengikut spec**

Ganti tepat: hero lead, type moment, h2 Tentang/Sejarah/DPRK/Kurikulum/Kehidupan/Kemudahan/Hubungi, life-intro, card nasyid, kurikulum intro, contact-close, og:description.

- [ ] **Step 2: Jalankan ujian sebahagian ayat**

Run: `powershell -ExecutionPolicy Bypass -File tests/copy-admissions-check.ps1`
Expected: FAIL hanya pada assertion kemasukan.

- [ ] **Step 3: Commit**

```bash
git add index.html
git commit -m "refactor: plain factual copy across landing page"
```

### Task 3: Seksyen kemasukan + nav

**Files:**
- Modify: `index.html`

**Interfaces:**
- Consumes: ayat Task 2.
- Produces: `<section id="kemasukan">` sebelum Hubungi, eyebrow 07, Hubungi jadi 08, pautan nav dan footer.

- [ ] **Step 1: Tambah seksyen**

Isi: heading "Kemasukan dan lawatan.", satu baris peringkat pengajian
(dari fakta sedia ada), satu baris "Yuran, tarikh dan dokumen belum disahkan
dalam sumber awam. Sila hubungi pihak sekolah.", butang tel.

- [ ] **Step 2: Kemas kini nav/footer/eyebrow**

Tambah `<li><a href="#kemasukan">Kemasukan</a></li>` pada nav utama dan footer.
Tukar eyebrow Hubungi 07→08.

- [ ] **Step 3: Jalankan ujian**

Run: `powershell -ExecutionPolicy Bypass -File tests/copy-admissions-check.ps1`
Expected: semua PASS.

- [ ] **Step 4: Commit**

```bash
git add index.html
git commit -m "feat: add honest admissions and visit section"
```

### Task 4: Verifikasi akhir

**Files:** tiada.

- [ ] **Step 1: Lighthouse + console**
Expected: 100/100/100, tiada failure, console kosong.
- [ ] **Step 2: Screenshot 320, 390, 1440**
Expected: nav muat, tiada overflow, seksyen kemasukan kelihatan.
- [ ] **Step 3: git status**
Expected: hanya WIP `.chip-list li` modified.
