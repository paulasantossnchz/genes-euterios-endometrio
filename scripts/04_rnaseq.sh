#!/usr/bin/env bash
# Procesamiento homogéneo de las 22 muestras con nf-core/rnaseq (STAR + Salmon).
# Revisa antes fetchngs_out/samplesheet/samplesheet.csv.
# Lanzar con:  nohup bash scripts/04_rnaseq.sh > rnaseq_wrapper.log 2>&1 &
source "$(dirname "$0")/00_env.sh"
cd "$PROJECT_DIR" || exit 1

echo "$(date '+%F %T')  INICIO rnaseq" >> estado.txt

# Solo las cuatro columnas que necesita rnaseq: sample, fastq_1, fastq_2, strandedness
cut -d, -f1-4 fetchngs_out/samplesheet/samplesheet.csv > samplesheet_rnaseq.csv

# Los parámetros van en un YAML: --gencode por línea de comandos daba un error de validación
cat > params_rnaseq.yaml <<EOF
input: samplesheet_rnaseq.csv
outdir: rnaseq_out
fasta: ref/GRCh38.primary_assembly.genome.fa
gtf: ref/gencode.v${GENCODE_RELEASE}.primary_assembly.annotation.gtf
gencode: true
EOF

nextflow run nf-core/rnaseq -r "$RNASEQ_VERSION" -profile conda \
  -params-file params_rnaseq.yaml \
  -c config/limites.config \
  -resume > rnaseq.log 2>&1

if [ $? -ne 0 ]; then
  echo "$(date '+%F %T')  FALLO rnaseq (mira rnaseq.log)" >> estado.txt
  exit 1
fi
echo "$(date '+%F %T')  OK rnaseq: terminado" >> estado.txt

# Copia ligera de lo que se usa en R (los datos pesados quedan fuera de git)
mkdir -p data/counts
cp rnaseq_out/star_salmon/salmon.merged.gene_counts.tsv                data/counts/
cp rnaseq_out/star_salmon/salmon.merged.gene_counts_length_scaled.tsv  data/counts/
cp rnaseq_out/multiqc/star_salmon/multiqc_report.html                  results/ 2>/dev/null || true
