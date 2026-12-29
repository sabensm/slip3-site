#!/bin/zsh
# Builds public/press/slip3-studios-press-kit.zip from raw/, public/brand/ and press/README.txt.
set -e
cd "${0:A:h}/.."
K=$(mktemp -d)/slip3-studios-press-kit
mkdir -p $K/{logos,app-icons,screenshots,founder}
cp public/brand/*.svg $K/logos/
cp public/brand/*1600.png $K/logos/
cp public/favicon.svg $K/logos/slip3-mark.svg
cp public/icon-512.png $K/logos/slip3-mark-512.png
sips -s format png raw/fl-icon.jpg --out $K/app-icons/formation-lab.png >/dev/null
sips -s format png raw/s5-icon.jpg --out $K/app-icons/starting-5.png >/dev/null
sips -s format png raw/fold-icon.jpg --out $K/app-icons/the-fold.png >/dev/null
sips -s format png raw/gg-icon.jpg --out $K/app-icons/golf-gone-far.png >/dev/null
sips -s format png raw/sm-icon.jpg --out $K/app-icons/sorry-mayor.png >/dev/null
sips -s format png raw/cc-icon.jpg --out $K/app-icons/chomp-chase.png >/dev/null
sips -s format png raw/fb-icon.jpg --out $K/app-icons/fort-bash.png >/dev/null
for f in raw/fl-store-0{1,2,3}-*.jpg raw/s5-store-0{1,3,6}-*.jpg raw/sm-0{1,4,6}-*.jpg; do
  sips -s format jpeg -s formatOptions 85 -Z 2348 $f --out $K/screenshots/$(basename $f) >/dev/null
done
cp raw/gg-0{1,3,4}-*.jpg raw/cc-0{1,2,5}-*.jpg raw/fb-0{1,2,4}-*.jpg $K/screenshots/   # game renders; not upscaled
cp raw/fold-shot1.jpg $K/screenshots/the-fold-library.jpg
cp raw/fold-shot2.jpg $K/screenshots/the-fold-recipe.jpg
cp public/img/mike-sabens.jpg $K/founder/mike-sabens.jpg
cp press/README.txt $K/README.txt
rm -f public/press/slip3-studios-press-kit.zip
(cd ${K:h} && zip -qrX - ${K:t}) > public/press/slip3-studios-press-kit.zip
ls -la public/press/slip3-studios-press-kit.zip
