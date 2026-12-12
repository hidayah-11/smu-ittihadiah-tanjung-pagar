$html = Get-Content index.html -Raw
$fail = $false
function Assert([string]$name, [bool]$cond) {
  if ($cond) { "PASS: $name" } else { "FAIL: $name"; $script:fail = $true }
}

Assert 'warga sekolah 700+' ($html -match '700')
Assert 'statistik lama 170+ dibuang' ($html -notmatch '170<')
Assert 'pengetua Siti Zainab' ($html -match 'Siti Zainab binti Abdul Wahab')
Assert 'PK Pentadbiran Anizrafiza' ($html -match 'Anizrafiza binti Zakaria')
Assert 'PK HEM Adnan' ($html -match 'Adnan bin Wazir')
Assert 'Penyelia SRU Rosniza' ($html -match 'Rosniza binti Nawi')
Assert 'peringkat Pra Sekolah' ($html -match 'Pra Sekolah')
Assert 'peringkat Tahap 1' ($html -match 'Tahap 1')
Assert 'peringkat Tahap 2' ($html -match 'Tahap 2')
Assert 'peringkat Menengah Rendah' ($html -match 'Menengah Rendah')
Assert 'peringkat Menengah Atas' ($html -match 'Menengah Atas')
Assert 'peperiksaan Ujian Metrik' ($html -match 'Ujian Metrik')
Assert 'peperiksaan UPKK' ($html -match 'UPKK')
Assert 'peperiksaan UPSRA' ($html -match 'UPSRA')
Assert 'peperiksaan PMRU' ($html -match 'PMRU')
Assert 'peperiksaan Psikometrik' ($html -match 'Psikometrik')
Assert 'badan beruniform Briged Bakti' ($html -match 'Briged Bakti')
Assert 'kelab Kalam Jamaie' ($html -match 'Kalam Jamaie')
Assert 'sukan Sepak Takraw' ($html -match 'Sepak Takraw')
Assert 'rumah sukan Khaibar' ($html -match 'Khaibar')
Assert 'rumah sukan Mu''tah' ($html -match "Mu'tah")
Assert 'rumah sukan Badar' ($html -match 'Badar')
Assert 'rumah sukan Hunain' ($html -match 'Hunain')
Assert 'Mahrajan Riadhi' ($html -match 'Mahrajan Riadhi')
Assert 'acara Tilawah al-Quran' ($html -match 'Tilawah al-Quran')
Assert 'acara Bijak Jawi' ($html -match 'Bijak Jawi')
Assert 'pencapaian MASSAK' ($html -match 'MASSAK')
Assert 'MASSAK NMY' ($html -match 'Johan Syarahan Bahasa Melayu')
Assert 'MASSAK gangsa pingpong' ($html -match 'Gangsa Pingpong')
Assert 'takwim 11 Jan 2026' ($html -match '11 Jan 2026')
Assert 'takwim 10 Okt 2026' ($html -match '10 Okt 2026')
Assert 'nota yuran dikekalkan' ($html -match 'Yuran, tarikh dan dokumen belum disahkan')
Assert 'nota e-mel dikekalkan' ($html -match 'E-mel ialah rekod lama')
Assert 'nota sumbangan dikekalkan' ($html -match 'Sila sahkan status semasa')
Assert 'nota aktiviti lama dibuang' ($html -notmatch 'Rekod 2024.2026 belum tersedia')
Assert 'nota peperiksaan lama dibuang' ($html -notmatch 'Sila sahkan jadual dan peperiksaan semasa')

if ($fail) { exit 1 } else { 'ALL PASS'; exit 0 }
