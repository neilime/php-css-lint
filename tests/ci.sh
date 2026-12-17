#!/bin/sh
set -eu

reports=${CI_REPORTS_DIR:-.}
if [ "${CI_TEST_COVERAGE:-true}" = true ]; then
    set -- --coverage-clover="$reports/clover.xml" "$@"
fi

exec phpunit --configuration tests/phpunit.xml --log-junit="$reports/junit.xml" "$@"
