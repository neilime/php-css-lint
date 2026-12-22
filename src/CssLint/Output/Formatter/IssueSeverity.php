<?php

declare(strict_types=1);

namespace CssLint\Output\Formatter;

enum IssueSeverity: string
{
    case CRITICAL = 'critical';
    case MAJOR = 'major';
    case MINOR = 'minor';
    case INFO = 'info';
}
