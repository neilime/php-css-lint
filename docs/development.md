# Development

## Setup

Use Docker and Make, or reopen the repository in a Dev Container. The Dev
Container runs `make setup` automatically. On the host, start with the same
command. It builds the PHP image and resolves the local Composer dependencies.

```sh
make setup
make lint
make test
```

`make ci` runs lint and tests together after setup. Run `make help` to list
project commands and `make shell` to open a terminal in the PHP image.
Pass PHPUnit arguments with `make test ARGS='--coverage-text'`.

The local image, PHP lint job and CSS reference generator read `.php-version`
because PHP CS Fixer does not support every PHP minor tested by the library.
Without that file, setup uses the Composer constraint and the resolver pinned
by the PHP CI workflow.

For a specific runtime, use the same override during setup and testing.

```sh
make PHP_VERSION=8.2 setup
make PHP_VERSION=8.2 test
```

The CLI tests download the sample style sheets when a fixture is missing. The first
run needs internet access. Run `php scripts/css-popular-downloader` inside
`make shell` to refresh the files.

## Checking code

`make lint` checks the source without changing it. Run `make lint-fix` to apply
PHP CS Fixer and Rector changes locally.

## Continuous integration

Super-Linter checks changed files on pull requests and the full repository on
other events. The repository checks also verify action pins and run CodeQL on
GitHub Actions. The two CSS samples are inputs to the CLI tests. Keep their
contents intact.

The shared PHP lint action runs PHP CS Fixer and Rector in dry-run mode and
checks the source with PHPStan. The PHP workflow discovers the supported PHP
minors from `composer.json`. It runs `composer test` on each version, adds JUnit
reporting and collects Cobertura coverage on the newest version only.

The shared reporting workflow publishes the combined results and sends coverage
to Codecov once. The `CI complete` job requires all checks and reporting to pass.

Release validation runs the same checks before publishing a version tag and
GitHub release. Dependabot tracks Composer dependencies, GitHub Actions and
Dev Container features. Renovate tracks the Dockerfile and Debian packages.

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
