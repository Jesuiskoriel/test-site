set -euo pipefail
ROOT=$(cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"

echo "Reconstruction du site."
rm -rf -- public/
mkdir -p public
cp -R assets/. public/
for page in pages/*.html; do
    echo "Construction de ${page#pages/}"
    scripts/buildpage.sh "$page"
done
echo "Site généré dans public/."
