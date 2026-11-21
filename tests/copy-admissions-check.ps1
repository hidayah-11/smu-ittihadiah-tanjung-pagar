$html = Get-Content index.html -Raw
$nav = [regex]::Match($html, '<nav class="primary-nav".*?</nav>', 'Singleline').Value
$footer = [regex]::Match($html, '<footer class="site-footer".*?</footer>', 'Singleline').Value
$admissions = [regex]::Match($html, '<section class="section[^"]*" id="kemasukan".*?</section>', 'Singleline').Value
$hubungi = [regex]::Match($html, '<section class="section[^"]*" id="hubungi".*?</section>', 'Singleline').Value
$fail = $false
function Assert([string]$name, [bool]$cond) {
  if ($cond) { "PASS: $name" } else { "FAIL: $name"; $script:fail = $true }
}
Assert 'admissions section exists' ($admissions.Length -gt 0)
Assert 'nav links to kemasukan' ($nav -match 'href="#kemasukan"')
Assert 'footer links to kemasukan' ($footer -match 'href="#kemasukan"')
Assert 'old slogan Sedia membantu gone' ($html -notmatch 'Sedia membantu')
Assert 'old slogan menghidupkan seni Islam gone' ($html -notmatch 'menghidupkan seni Islam')
Assert 'hubungi heading plain' ($hubungi -match 'Hubungi pihak sekolah\.')
Assert 'hubungi eyebrow 08' ($hubungi -match '>08</span>Hubungi')
Assert 'admissions has unverified note' ($admissions -match 'belum disahkan')
Assert 'no invented fee amount' ($html -notmatch 'RM[0-9]')
$navHrefs = [regex]::Matches($nav, '<a href="#([^"]+)"') | ForEach-Object { $_.Groups[1].Value }
$expected = @('tentang','sejarah','dprk','kurikulum','kehidupan','kemudahan','kemasukan','hubungi')
Assert 'nav order matches section numbers' (($navHrefs -join ',') -eq ($expected -join ','))
if ($fail) { exit 1 } else { 'ALL PASS'; exit 0 }
