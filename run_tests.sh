#!/bin/bash

./compile.sh || exit 1

passed=0
failed=0

for f in tests/valid/*.sq; do
    if ./build/squirrel "$f" > /dev/null 2>&1; then
        echo "PASS  $f"
        passed=$((passed + 1))
    else
        echo "FAIL  $f (trebuia acceptat)"
        failed=$((failed + 1))
    fi
done

for f in tests/invalid/*.sq; do
    ./build/squirrel "$f" > /dev/null 2>&1
    code=$?
    if [ "$code" -eq 1 ]; then
        echo "PASS  $f"
        passed=$((passed + 1))
    else
        echo "FAIL  $f (trebuia respins cu eroare, cod $code)"
        failed=$((failed + 1))
    fi
done

echo "passed: $passed, failed: $failed"
[ "$failed" -eq 0 ]