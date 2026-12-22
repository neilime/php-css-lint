<?php

// The consumer's vendor/bin is first on PATH. Check the installed executable.
foreach (['color: red' => 0, 'unknown-property: invalid' => 1] as $declaration => $expected) {
    $css = ".example { $declaration; }";
    passthru('php-css-lint ' . escapeshellarg($css), $actual);
    if ($actual !== $expected) {
        throw new RuntimeException("Expected exit code $expected for '$css', got $actual.");
    }
}
