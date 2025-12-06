# Method 2: One-liner with wget (if you prefer wget)
# Generate URL list and download
curl -s "https://archive.org/download/mame251/" | \
grep -oE 'href="[^"]*\.zip"' | \
sed 's/href="//; s/"$//' | \
while read filename; do
    echo "https://archive.org/download/mame251/$filename"
done | wget -P mame251_roms -i - --limit-rate=0 --retry-connrefused --waitretry=1 --read-timeout=20 --timeout=15 -t 3

# Method 3: Parallel wget using xargs
curl -s "https://archive.org/download/mame251/" | \
grep -oE 'href="[^"]*\.zip"' | \
sed 's/href="//; s/"$//' | \
xargs -n 1 -P 4 -I {} wget -P mame251_roms "https://archive.org/download/mame251/{}"

# Method 4: Using curl in parallel
curl -s "https://archive.org/download/mame251/" | \
grep -oE 'href="[^"]*\.zip"' | \
sed 's/href="//; s/"$//' | \
xargs -n 1 -P 4 -I {} curl -L -o "mame251_roms/{}" "https://archive.org/download/mame251/{}"

