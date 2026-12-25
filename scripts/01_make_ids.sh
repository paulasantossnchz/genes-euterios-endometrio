#!/usr/bin/env bash
# Genera ids.csv (un SRR por línea) a partir de los BioProjects de ENA.
#   GSE86491  -> PRJNA342633 (40 runs en el BioProject; nos quedamos con 14: GSM2304489-GSM2304502)
#   GSE114296 -> PRJNA470821 (10 runs = 8 muestras; dos GSM tienen 2 runs y se fusionan solos)
set -euo pipefail
source "$(dirname "$0")/00_env.sh"
cd "$PROJECT_DIR"
mkdir -p metadata

for P in PRJNA342633 PRJNA470821; do
  curl -s "https://www.ebi.ac.uk/ena/portal/api/filereport?accession=${P}&result=read_run&fields=run_accession,experiment_accession,sample_alias,library_layout,read_count&format=tsv" \
    > "metadata/${P}_runs.tsv"
  echo "$P: $(tail -n +2 metadata/${P}_runs.tsv | wc -l) runs"
done

# 14 GSM de GSE86491
seq 2304489 2304502 | sed 's/^/GSM/' > metadata/gsm_GSE86491.txt

awk -F'\t' 'NR==FNR{g[$1]; next} FNR>1 && ($3 in g){print $1}' \
    metadata/gsm_GSE86491.txt metadata/PRJNA342633_runs.tsv > metadata/ids_86491.txt
tail -n +2 metadata/PRJNA470821_runs.tsv | cut -f1 > metadata/ids_114296.txt
cat metadata/ids_86491.txt metadata/ids_114296.txt > ids.csv

wc -l metadata/ids_86491.txt metadata/ids_114296.txt ids.csv   # esperado: 14, 10, 24
