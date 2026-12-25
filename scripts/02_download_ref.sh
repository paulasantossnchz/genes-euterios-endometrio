#!/usr/bin/env bash
# Descarga FASTA y GTF de GENCODE (misma release, primary assembly, GRCh38).
set -euo pipefail
source "$(dirname "$0")/00_env.sh"
mkdir -p "$PROJECT_DIR/ref" && cd "$PROJECT_DIR/ref"

BASE="https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/release_${GENCODE_RELEASE}"
wget -c "${BASE}/GRCh38.primary_assembly.genome.fa.gz"
wget -c "${BASE}/gencode.v${GENCODE_RELEASE}.primary_assembly.annotation.gtf.gz"
gunzip -f *.gz

# Comprobaciones rápidas: ambos deben usar chr1, chr2...
grep -v '^#' "gencode.v${GENCODE_RELEASE}.primary_assembly.annotation.gtf" | cut -f1 | sort -u | head -5
grep '^>' GRCh38.primary_assembly.genome.fa | head -3
ls -lh
