$diff = (git diff -- assets/css/styles.css | Out-String)
$ok = $diff -match 'white-space: nowrap' -and $diff -match 'font-size: \.85rem'
if ($ok) { 'PASS: protected chip WIP is uncommitted' } else { 'FAIL: protected chip WIP is not in working tree diff' }
if ($ok) { exit 0 } else { exit 1 }
