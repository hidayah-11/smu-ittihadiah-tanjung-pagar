$html = Get-Content index.html -Raw
$fail = $false
function Assert([string]$name, [bool]$cond) {
  if ($cond) { "PASS: $name" } else { "FAIL: $name"; $script:fail = $true }
}

$imgs = @{
  'halaman-sekolah.jpg' = 'Pemandangan hadapan dan pintu pagar utama SMU(A) Ittihadiah Tanjung Pagar'
  'peperiksaan.jfif' = 'Suasana pembelajaran dan persediaan peperiksaan pelajar di dalam kelas'
  'lawatan-sambil-belajar.jfif' = 'Rombongan Lawatan Sambil Belajar ke JAKIM, UIA dan Masjid Tuanku Mizan Zainal Abidin.'
  'stem-2026.jpeg' = 'Penyertaan pelajar dalam Karnival STEM Peringkat Negeri Kelantan 2026'
}
foreach ($name in $imgs.Keys) {
  Assert "fail wujud $name" (Test-Path (Join-Path 'assets\img' $name))
  Assert "pautan $name dalam HTML" ($html -match [regex]::Escape("src=`"assets/img/$name`""))
  Assert "kapsyen $name" ($html -match [regex]::Escape($imgs[$name]))
}

$life = [regex]::Match($html, '<section class="[^"]*" id="kehidupan".*?</section>', 'Singleline').Value
$kemasukan = [regex]::Match($html, '<section class="[^"]*" id="kemasukan".*?</section>', 'Singleline').Value
Assert 'lawatan dalam bahagian kehidupan' ($life -match 'lawatan-sambil-belajar.jfif')
Assert 'stem dalam bahagian takwim/kemasukan' ($kemasukan -match 'stem-2026.jpeg')
Assert 'stem tiada dalam kehidupan' ($life -notmatch 'stem-2026.jpeg')
Assert 'lawatan tiada dalam kemasukan' ($kemasukan -notmatch 'lawatan-sambil-belajar.jfif')

Assert 'gambar asal sekolah-himpunan dikekalkan' ($html -match 'sekolah-himpunan.jpg')
Assert 'gambar asal peta dikekalkan' ($html -match 'peta-ketereh.jpg')
Assert 'modifier potret wujud' ((Get-Content assets\css\styles.css -Raw) -match 'photo-slot--portrait')
Assert 'modifier segi empat sama wujud' ((Get-Content assets\css\styles.css -Raw) -match 'photo-slot--square')

$srcs = [regex]::Matches($html, 'src="(assets/img/[^"]+)"') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
$missing = @()
foreach ($src in $srcs) {
  if (-not (Test-Path ($src -replace '/', '\'))) { $missing += $src }
}
Assert "semua $($srcs.Count) pautan img tempatan sah" ($missing.Count -eq 0)
if ($missing.Count) { "MISSING: $($missing -join ', ')" }

if ($fail) { exit 1 } else { 'ALL PASS'; exit 0 }
