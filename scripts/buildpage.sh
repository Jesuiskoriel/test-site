
set -euo pipefail

ROOT=$(cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 pages/PAGE.html" >&2
    exit 1
elif [[ "$1" != pages/*.html || "${1#pages/}" == */* || ! -f "$1" ]]; then
    echo "$0: page introuvable ou chemin incorrect : $1" >&2
    exit 1
fi

# Protéger les caractères utilisés par sed.
escape_replacement() {
    sed 's/[\\&~]/\\&/g'
}

buildpage() {
    local FILE TITLE DATE FILE_PATTERN
    FILE="${1#pages/}"
    TITLE=$(head -n 1 "$1")
    DATE=$(date '+%d/%m/%Y')
    # Protéger le titre avant de l’insérer dans le HTML.
    TITLE=$(printf '%s' "$TITLE" | sed 's/\&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g')
    TITLE=$(printf '%s' "$TITLE" | escape_replacement)
    FILE_PATTERN=$(printf '%s' "$FILE" | sed 's/[][\.^$*~\\]/\\&/g')
    sed -e "s~{{TITLE}}~${TITLE}~g" \
        -e "s~href=\"${FILE_PATTERN}\"~& class=\"current\"~" \
        layout/before.html
    tail -n +2 "$1"
    sed "s~{{DATE}}~${DATE}~g" layout/after.html
}

mkdir -p public
buildpage "$1" > "public/${1#pages/}"
