# Development

## Setup

Docker and Make are the only local prerequisites. The PHP image, lint job and
CSS reference generator read the default PHP version from `.php-version`.
Keep this version within [PHP CS Fixer's supported range](https://github.com/PHP-CS-Fixer/PHP-CS-Fixer).

```sh
make setup
```

## Running tests

```sh
make test
```

The CLI tests download the sample stylesheets when a fixture is missing. The first
run needs internet access. Run `php scripts/css-popular-downloader` inside
`make shell` to refresh the files.

To test a different supported runtime, pass the same override to both commands.

```sh
make PHP_VERSION=8.2 setup
make PHP_VERSION=8.2 test
```

## Checking code

`make lint` checks the source without changing it. Run `make lint-fix` to apply
PHP CS Fixer and Rector changes locally.

## Continuous integration

The shared PHP lint action runs PHP CS Fixer and Rector in dry-run mode and
checks the source with PHPStan. The PHP workflow discovers the supported PHP
minors from `composer.json`. It runs `composer test` on each version, adds JUnit
reporting and collects Cobertura coverage on the newest version only.

The shared reporting workflow publishes the combined results and sends coverage
to Codecov once. The `CI complete` job requires all checks and reporting to pass.

## CSS reference data

Run this command to regenerate the checked-in CSS references from W3C and MDN data.

```sh
make generate-css-referentials
```

The scheduled `Update CSS Referential` workflow runs every Sunday and can also be
started manually from `main`. It regenerates and formats the reference files,
then runs the shared PHP lint and test actions. After both pass, the
`create-and-merge-pull-request` action commits only `src/CssLint/Referential`
and merges the update. Concurrent updates run one at a time.

The action checks that the PR head has not changed since creation and respects
branch protection. It does not require GitHub's optional auto-merge setting.

MDN property aliases are included when at least one browser reports support without a removal version. Aliases retain their own classification when available; otherwise, they enter the non-standard compatibility list. Property value aliases are not imported as property names.

Maintain manual non-standard property and at-rule additions in [`css-referential-overrides.php`](../css-referential-overrides.php) at the repository root. The generator rejects entries already supplied by W3C or MDN, so remove an override when it becomes available upstream.
