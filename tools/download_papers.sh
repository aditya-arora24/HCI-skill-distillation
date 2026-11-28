#!/bin/bash
# Downloads the check-in 2 papers into papers/. Run from the repository folder: ./tools/download_papers.sh
# Holdout papers are saved as V01.pdf and V02.pdf. Do not open them until the taxonomy is frozen.
cd "$(dirname "$0")/.." || exit 1

get() {
  out="$1"; url="$2"
  if [ -f "$out" ] && head -c 4 "$out" | grep -q "%PDF"; then echo "already there: $out"; return; fi
  curl -sSL -A "Mozilla/5.0" -o "$out" "$url"
  if head -c 4 "$out" 2>/dev/null | grep -q "%PDF"; then
    echo "ok: $out"
  else
    rm -f "$out"
    echo "FAILED: $out  -> open $url in your browser and save it as $out"
  fi
}

mkdir -p papers/extraction papers/holdout
if [ ! -f papers/extraction/P01_schemmer2023.pdf ] && [ -f 1-paper/paper.pdf ]; then
  cp 1-paper/paper.pdf papers/extraction/P01_schemmer2023.pdf
fi
get papers/extraction/P01_schemmer2023.pdf https://arxiv.org/pdf/2302.02187v3
get papers/extraction/P02_zhang2020.pdf       https://arxiv.org/pdf/2001.02114
get papers/extraction/P03_bucinca2021.pdf     https://arxiv.org/pdf/2102.09692
get papers/extraction/P04_bansal2021.pdf      https://arxiv.org/pdf/2006.14779
get papers/extraction/P05_vasconcelos2023.pdf https://arxiv.org/pdf/2212.06823
get papers/extraction/P06_zhang2024.pdf       https://www.mmi.ifi.lmu.de/pubdb/publications/pub/zhangt2024muc/zhangt2024muc.pdf
get papers/extraction/P07_he2023.pdf          https://arxiv.org/pdf/2301.11333
get papers/extraction/P08_ma2025.pdf          https://mingyin.org/paper/CHI-25/deliberation.pdf
get papers/holdout/V01.pdf                    https://arxiv.org/pdf/2301.07255
get papers/holdout/V02.pdf                    https://repository.tudelft.nl/file/File_feb90ed8-2bc2-4447-aeab-46dd66ff623b
