#!/usr/bin/env bash
# Descarga de FASTQ y creación del samplesheet para nf-core/rnaseq.
# Lanzar con:  nohup bash scripts/03_fetchngs.sh > fetchngs_wrapper.log 2>&1 &
source "$(dirname "$0")/00_env.sh"
cd "$PROJECT_DIR" || exit 1

echo "$(date '+%F %T')  INICIO fetchngs" >> estado.txt
nextflow run nf-core/fetchngs -r "$FETCHNGS_VERSION" -profile conda \
  --input ids.csv \
  --outdir fetchngs_out \
  --nf_core_pipeline rnaseq \
  -c config/limites.config \
  -resume > fetchngs.log 2>&1

if [ $? -ne 0 ]; then
  echo "$(date '+%F %T')  FALLO fetchngs (mira fetchngs.log)" >> estado.txt
  exit 1
fi
echo "$(date '+%F %T')  OK fetchngs" >> estado.txt
