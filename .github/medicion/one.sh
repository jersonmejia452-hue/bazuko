a=$(date +%s%N); node --experimental-test-module-mocks --test --test-reporter=dot "$1" >/tmp/o.$$ 2>&1; c=$?
echo "FILETIME $(( ($(date +%s%N)-a)/1000000 )) $c $(basename "$1")"
