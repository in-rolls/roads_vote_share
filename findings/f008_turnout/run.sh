#!/bin/sh
set -eu
Rscript findings/f008_turnout/check.R
if [ ! -f data/204.xml ]; then
    curl -fsSL https://raw.githubusercontent.com/raphael-susewind/india-religion-politics/c8e6bf40443ecc01b0e5232a2b7fe076e460a73c/upvidhansabha2017/204.xml -o data/204.xml.tmp
    mv data/204.xml.tmp data/204.xml
fi
echo 'd031dcadf75be84702130fdb26314f865bc2ca632e09bad1fdfe651a60aef585  data/204.xml' | shasum -a 256 -c -
python3 - <<'PY'
from xml.etree import ElementTree

from pathlib import Path

pages = Path("data/204.xml").read_text().split('<?xml version="1.0" ?>')
cells = ElementTree.fromstring(pages[7])
row = {
    c.get("x"): c.text.strip()
    for c in cells
    if c.get("p") == "7" and c.get("w") == "1009"
}
assert row["215"] == "326"
assert row["703"] == "01 1247"
assert int(row["840"]) + int(row["977"]) == int(row["1251"]) == 725
print(row)
PY
