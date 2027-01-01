<?php
// Adds Czech koruna and Czechia to EverShelf's settings.
// Each change is skipped once upstream includes it. The build fails if the code moved.
$changes = [
    ['index.html', 'value="CZK"',
        '<option value="PLN" data-i18n="settings.currency.pln">zł Polish złoty</option>',
        '$0<option value="CZK">Kč Czech koruna (CZK)</option>'],
    ['index.html', 'value="Czech Republic"',
        '<option value="Austria" data-i18n="settings.price.country.austria">🇦🇹 Austria</option>',
        '$0<option value="Czech Republic">🇨🇿 Czechia</option>'],
    ['assets/js/app.js', "'Czech Republic': 'CZK'",
        "'Poland': 'PLN',",
        "$0 'Czech Republic': 'CZK',"],
    // These two screens showed € for every currency except USD and GBP.
    ['assets/js/app.js', "return _currencySymbol(c);",
        "return c === 'USD' ? '$' : c === 'GBP' ? '£' : '€';",
        "return _currencySymbol(c);"],
    ['assets/js/app.js', "const sym = _currencySymbol(getSettings().price_currency);",
        "const sym = getSettings().price_currency === 'USD' ? '$' : (getSettings().price_currency === 'GBP' ? '£' : '€');",
        "const sym = _currencySymbol(getSettings().price_currency);"],
];
foreach ($changes as [$file, $done, $find, $replace]) {
    $path = "/var/www/html/$file";
    $text = file_get_contents($path);
    if (str_contains($text, $done)) {
        echo "Already present: $done\n";
        continue;
    }
    if (substr_count($text, $find) !== 1) {
        fwrite(STDERR, "CZK patch no longer matches $file: $find\n");
        exit(1);
    }
    file_put_contents($path, str_replace($find, str_replace('$0', $find, $replace), $text));
    echo "Patched $file: $done\n";
}
