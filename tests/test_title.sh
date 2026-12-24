for c in "Hello, World|Hello-World" "v1.2: Final!|v1-2-Final-" "plain|plain"; do
  got=$(bash scripts/title.sh "${c%%|*}")
  [ "$got" = "${c#*|}" ] || { echo "FAIL title: got '$got', want '${c#*|}'"; exit 1; }
done
echo "ok title"
