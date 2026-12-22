<?php

declare(strict_types=1);

namespace CssLint\Output\Formatter;

enum AnnotationType: string
{
    case ERROR = 'error';
    case WARNING = 'warning';
    case NOTICE = 'notice';
}
