# PHP CSS Lint

<p align="center">
  <a href="https://github.com/neilime/php-css-lint" target="_blank"><img src="https://repository-images.githubusercontent.com/79255687/759bde80-eaaa-11e9-8919-6a8ad3b4a34d" alt="PHP CSS Lint" width="600"></a>
</p>

[![Main CI](https://github.com/neilime/php-css-lint/actions/workflows/main-ci.yml/badge.svg)](https://github.com/neilime/php-css-lint/actions/workflows/main-ci.yml)
[![codecov](https://codecov.io/gh/neilime/php-css-lint/branch/main/graph/badge.svg?token=eMuwgNub7Z)](https://codecov.io/gh/neilime/php-css-lint)
[![Latest Stable Version](https://poser.pugx.org/neilime/php-css-lint/v/stable)](https://packagist.org/packages/neilime/php-css-lint)
[![Total Downloads](https://poser.pugx.org/neilime/php-css-lint/downloads)](https://packagist.org/packages/neilime/php-css-lint)
[![License](https://poser.pugx.org/neilime/php-css-lint/license)](https://packagist.org/packages/neilime/php-css-lint)
[![Sponsor](https://img.shields.io/badge/%E2%9D%A4-Sponsor-ff69b4)](https://github.com/sponsors/neilime)

PHP CSS Lint checks CSS files and strings from the command line or from PHP.
It supports [W3C](https://www.w3.org/Style/CSS/) and [MDN](https://developer.mozilla.org/en-US/docs/Web/CSS) CSS specifications.

```txt
===========================================================

  ____  _              ____ ____ ____    _     _       _
 |  _ \| |__  _ __    / ___/ ___/ ___|  | |   (_)_ __ | |_
 | |_) | '_ \| '_ \  | |   \___ \___ \  | |   | | '_ \| __|
 |  __/| | | | |_) | | |___ ___) |__) | | |___| | | | | |_
 |_|   |_| |_| .__/   \____|____/____/  |_____|_|_| |_|\__|
             |_|

===========================================================

# Lint CSS file "/path/to/css/file.css"...
    - [invalid_property_declaration]: property - Unknown property "bordr-top-style" (line 3, column 5 to line 3, column 27)
    - [unclosed_token]: block - Unclosed "block" detected (line 1, column 23 to line 6, column 2)
 => Failure: CSS file "/path/to/css/file.css" is invalid CSS.
```

## Support

[Sponsor development](https://github.com/sponsors/neilime).

## Contributing

See the [contribution guide](CONTRIBUTING.md).

## Documentation

1. [Installation](./docs/installation.md)
2. [Usage](./docs/usage.md)
3. [Development](./docs/development.md)
4. [Code Coverage](https://codecov.io/gh/neilime/php-css-lint)
5. [PHP Doc](https://neilime.github.io/php-css-lint/phpdoc)
