#!/bin/sh
# Checks greet.sh behaviour; exits non-zero on any failure.
dir=$(dirname "$0")
fail=0

out=$(sh "$dir/greet.sh" Ada); rc=$?
if [ "$out" != "hello Ada" ] || [ $rc -ne 0 ]; then
  echo "FAIL: greeting (out='$out' rc=$rc)" >&2; fail=1
fi

err=$(sh "$dir/greet.sh" 2>&1 >/dev/null); rc=$?
if [ "$err" != "usage: greet.sh NAME" ] || [ $rc -ne 2 ]; then
  echo "FAIL: usage (err='$err' rc=$rc)" >&2; fail=1
fi

[ $fail -eq 0 ] && echo "ok"
exit $fail
