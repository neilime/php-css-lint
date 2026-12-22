<?php

declare(strict_types=1);

namespace CssLint\Output;

use Override;

/**
 * Standard output implementation that writes to stdout.
 */
class StdoutOutput implements OutputInterface
{
    #[Override]
    public function write(string $content): void
    {
        echo $content;
    }

    #[Override]
    public function writeLine(string $content): void
    {
        echo $content . PHP_EOL;
    }
}
