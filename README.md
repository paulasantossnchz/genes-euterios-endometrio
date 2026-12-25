# ¿Cuándo se activa en el ciclo menstrual humano el programa génico euterio?

Trabajo de la asignatura *Estudios in silico en Biomedicina* (Máster en Bioinformática, Universitat de València).
Reanálisis homogéneo de RNA-seq de endometrio (GSE86491, GSE114296) y test de enriquecimiento de los 149 genes
reclutados en el linaje euterio (Marinić et al., 2021).

## Estructura

```
_quarto.yml       configuración del book de Quarto (capítulos y apéndices)
index.qmd         resumen y abstract
introduccion.qmd, datos.qmd, metodos.qmd, resultados.qmd, discusion.qmd,
conclusiones.qmd, referencias.qmd, anexo_tecnico.qmd
                  capítulos del book
analysis/         análisis en R, en orden: 02_exploracion → 03_expresion_diferencial
                  → 04_GSE234368 → 05_fisher → 06_funcional (apéndices del book)
_freeze/          resultados guardados de analysis/, para generar el book sin repetir el análisis
scripts/          pipeline de procesamiento (00_env → 04_rnaseq) y 149genes.R
config/           límites de recursos para Nextflow y colores de las figuras (colors_config.R)
data/             samples.csv, lista y mapeo de los 149 genes, MultiQC
                  (los datos pesados no se versionan; ver .gitignore)
output/           tablas y figuras de cada análisis (los .rds no se versionan)
figuras/          figuras propias del informe
environment.yml   entorno conda (R + Quarto)
environment.lock.yml  versiones exactas instaladas (conda env export --no-builds)
.here             marca la raíz del proyecto para here::here()
```

## Versiones

| Componente | Versión |
|---|---|
| nf-core/fetchngs | 1.13.0 |
| nf-core/rnaseq | 3.27.0 |
| GENCODE | release 50 (GRCh38.p14), comprehensive, primary assembly |

## Cómo reproducirlo

**1. Procesamiento de lecturas** (servidor Linux con Nextflow, Java y conda; sin Docker):

```bash
git clone https://github.com/paulasantossnchz/genes-euterios-endometrio ~/endometrio_rnaseq && cd ~/endometrio_rnaseq
bash scripts/01_make_ids.sh
bash scripts/02_download_ref.sh
nohup bash scripts/03_fetchngs.sh > fetchngs_wrapper.log 2>&1 &
# revisar fetchngs_out/samplesheet/samplesheet.csv, y entonces:
nohup bash scripts/04_rnaseq.sh > rnaseq_wrapper.log 2>&1 &
```

Estado en `estado.txt`; logs en `fetchngs.log` y `rnaseq.log`.

**2. Análisis y book** (entorno conda):

```bash
conda env create -f environment.yml
conda activate endometrio
# copiar a data/ salmon.merged.gene.SummarizedExperiment.rds desde rnaseq_out/star_salmon/
quarto render                # genera el book en _book/ (se abre con _book/index.html)
```

El book ejecuta los análisis de `analysis/` en orden. Con `_freeze/` en el repositorio, solo se vuelven a ejecutar los que hayan cambiado.

Los datos de GEO (GSE234368) y STRING se descargan solos la primera vez en `data/`.

## Notas

- Los datos pesados (FASTQ, BAM, referencias, `work/`) están en `.gitignore`; se regeneran con los scripts.
- Citar nf-core/rnaseq, nf-core/fetchngs y Nextflow según sus guías de citación.
