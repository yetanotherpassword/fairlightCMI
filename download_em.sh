# Method 3: Parallel wget using xargs
curl -s "https://archive.org/download/mame251/" | \
grep -oE 'href="[^"]*\.zip"' | \
sed 's/href="//; s/"$//' | \
xargs -n 1 -P 4 -I {} wget -P mame251_roms "https://archive.org/download/mame251/{}"

