#!/bin/sh
# Prüft den Löschschutz: sh tests/loeschschutz.sh
here=$(cd "$(dirname "$0")/.." && pwd)
hook="$here/plugins/projekt-experte/hooks/loeschschutz.sh"
tmp=$(mktemp -d); mkdir -p "$tmp/an/.projekt-experte" "$tmp/aus"
: > "$tmp/an/.projekt-experte/schutz-an"; echo x > "$tmp/an/da.txt"; echo x > "$tmp/aus/da.txt"
fail=0; n=0
check() { # erwartet ordner json
  n=$((n+1))
  printf '%s' "$3" | CLAUDE_PROJECT_DIR="$tmp/$2" sh "$hook" >/dev/null 2>&1; got=$?
  [ "$got" = "$1" ] || { echo "FEHLER (erwartet $1, bekam $got): $3"; fail=$((fail+1)); }
}
b() { printf '{"tool_name":"Bash","tool_input":{"command":"%s","description":"x"}}' "$1"; }
for c in 'rm a' 'rm -rf .' 'cd x && rm a' '/bin/rm a' 'sudo rm a' 'ls | xargs rm' 'echo a\nrm b' 'find . -name x -delete' 'find . -exec rm {} +' 'git clean -fd' 'git reset --hard HEAD' 'git push --force' 'git branch -D x' 'del a.txt' 'Remove-Item a' 'bash -c \"rm a\"' 'echo $(rm a)' 'gh repo delete x'; do check 2 an "$(b "$c")"; done
for c in 'ls -la' 'git status' 'git push -u origin main' 'mkdir -p _abgelegt' 'mv a _abgelegt/a' 'cp a b' 'npm run format:check' 'grep -r warm .' 'git commit -m term' 'cat model.txt'; do check 0 an "$(b "$c")"; done
check 0 aus "$(b 'rm a')"
check 2 an "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$tmp/an/da.txt\",\"content\":\"y\"}}"
check 0 an "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$tmp/an/neu.txt\",\"content\":\"rm a\"}}"
check 0 aus "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$tmp/aus/da.txt\",\"content\":\"y\"}}"
echo "$((n-fail))/$n bestanden"
[ $fail = 0 ] || exit 1
# Mac-sed kennt keine GNU-Erweiterungen: unter GNU denselben Lauf mit --posix wiederholen.
if [ -z "$POSIXLAUF" ] && sed --version 2>/dev/null | grep -q GNU; then
  mkdir -p "$tmp/bin"; printf '#!/bin/sh\nexec %s --posix "$@"\n' "$(command -v sed)" > "$tmp/bin/sed"; chmod +x "$tmp/bin/sed"
  echo "mit POSIX-sed:"; POSIXLAUF=1 PATH="$tmp/bin:$PATH" sh "$0"
fi
