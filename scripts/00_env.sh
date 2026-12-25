#!/usr/bin/env bash
# Variables comunes. Se carga con: source scripts/00_env.sh
# Ajusta PROJECT_DIR si el repo no está en ~/endometrio_rnaseq.

export PROJECT_DIR="${PROJECT_DIR:-$HOME/endometrio_rnaseq}"
export PATH="$HOME/miniforge3/bin:$PATH"          # ajusta si Nextflow está en otra ruta

# Versiones fijadas (anótalas también en el informe)
export FETCHNGS_VERSION="1.13.0"
export RNASEQ_VERSION="3.27.0"
export GENCODE_RELEASE="50"                       # GRCh38.p14, anotación comprehensive, primary assembly

# Reutiliza los entornos conda ya construidos
export NXF_CONDA_CACHEDIR="$PROJECT_DIR/work/conda"
