param([ValidateSet('nav','hero','support','all')][string]$Check='all')
$html = Get-Content index.html -Raw
$fail = $false
function Assert([string]$name, [bool]$cond) {
  if ($cond) { "PASS: $name" } else { "FAIL: $name"; $script:fail = $true }
}
if ($Check -in @('nav','all')) {
  $nav = [regex]::Match($html, '<nav class="primary-nav".*?</nav>', 'Singleline').Value
  Assert 'nav has #sejarah' ($nav -match 'href="#sejarah"')
  Assert 'nav has #kemudahan' ($nav -match 'href="#kemudahan"')
}
if ($Check -in @('hero','all')) {
  $hero = [regex]::Match($html, '<div class="hero-actions">.*?</div>', 'Singleline').Value
  Assert 'hero tel link' ($hero -match 'href="tel:\+601165732699"')
  Assert 'hero phone label' ($hero -match 'Hubungi 011-6573 2699')
  Assert 'hero CTA count 2' (([regex]::Matches($hero, 'class="btn ')).Count -eq 2)
}
if ($Check -in @('support','all')) {
  $kem = [regex]::Match($html, '<section class="section" id="kemudahan".*?</section>', 'Singleline').Value
  $footer = [regex]::Match($html, '<footer class="site-footer".*?</footer>', 'Singleline').Value
  Assert 'no support-card in kemudahan' ($kem -notmatch 'support-card')
  Assert 'footer support-note' ($footer -match 'support-note')
  Assert 'footer caveat phrase' ($footer -match 'Sila sahkan status semasa')
  Assert 'footer support link hubungi' ($footer -match 'class="support-note"[\s\S]*?href="#hubungi"')
  Assert 'heading Kemudahan sekolah' ($kem -match 'Kemudahan sekolah')
}
if ($fail) { exit 1 } else { 'ALL PASS'; exit 0 }
