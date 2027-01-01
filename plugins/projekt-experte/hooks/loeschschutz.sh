#!/bin/sh
# Blockt die üblichen Lösch- und Überschreibwege, aber nur in Ordnern,
# in denen der Projekt-Experte arbeitet. Ein Netz, keine Garantie.
dir="${CLAUDE_PROJECT_DIR:-$PWD}"
[ -f "$dir/.projekt-experte/schutz-an" ] || exit 0

input=$(cat)

nein() {
  echo "Projekt-Experte Löschschutz: $1" >&2
  exit 2
}

if printf '%s' "$input" | grep -Eq '"tool_name"[[:space:]]*:[[:space:]]*"Write"'; then
  file=$(printf '%s' "$input" | sed -n 's/.*"file_path"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | sed 's#\\\\#/#g')
  [ -n "$file" ] && [ -s "$file" ] && nein "Vorhandene Datei nicht komplett überschreiben. Erst sichern, dann gezielt mit Edit ändern."
  exit 0
fi

# Nur den Befehl prüfen, nicht die Beschreibung.
# -E, weil das sed von macOS kein \| kennt.
cmd=$(printf '%s' "$input" | sed -En 's/.*"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | sed 's/\\n/;/g; s/\\t/ /g')
[ -n "$cmd" ] || cmd=$input

start='(^|[;&|({`]|\$\(|"|'\''|xargs |sudo |-exec )[[:space:]]*'
ende='([^[:alnum:]_-]|$)'

printf '%s' "$cmd" | grep -Eiq "${start}([^[:space:];&|]*/)?(rm|rmdir|unlink|shred|del|erase|rd|ri|Remove-Item|Clear-Content|truncate|format|mkfs[.a-z0-9]*)${ende}" \
  && nein "Löschbefehl blockiert. Verschiebe nach _abgelegt/ und frag vorher."
printf '%s' "$cmd" | grep -Eiq "${start}find[[:space:]].*[[:space:]]-delete${ende}" \
  && nein "find -delete ist blockiert."
printf '%s' "$cmd" | grep -Eiq "${start}git[[:space:]]+(clean|rm|reset[[:space:]]+--hard|checkout[[:space:]]+(--[[:space:]]|\.)|restore[[:space:]]|branch[[:space:]]+-[dD]|push[[:space:]].*(--force|-f${ende}|--delete))" \
  && nein "Dieser git-Befehl kann Arbeit verwerfen."
printf '%s' "$cmd" | grep -Eiq "${start}gh[[:space:]]+repo[[:space:]]+delete" \
  && nein "Repos werden nicht gelöscht."
exit 0
