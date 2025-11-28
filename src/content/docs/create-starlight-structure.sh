#!/usr/bin/env bash

# Este script crea la estructura de carpetas y archivos .mdx
# para el Manual de Usuario de Starlight/Astro, basado en el diseño propuesto.
# Se asume que estás ejecutando este script dentro de la carpeta /src/content/docs

# 1. Variables y Directorio Base
BASE_DIR="manual-usuario"
CONTENT_DIR="/src/content/docs" # Opcional: ajusta si ejecutas fuera de docs/

echo "Creando la estructura de documentación en: ${CONTENT_DIR}"
echo "--------------------------------------------------------"

# Función para crear un archivo .mdx con contenido básico (frontmatter)
create_mdx() {
    FILEPATH=$1
    TITLE=$2
    # El frontmatter es crucial para Starlight, define el título de la página y la barra lateral.
    cat <<EOF > "$FILEPATH"
---
title: "$TITLE"
---

# $TITLE

Escribe el contenido de esta sección aquí.
EOF
    echo "  - Creado: $FILEPATH"
}

# 2. Crear el archivo principal (Portada del sitio)
create_mdx "index.mdx" "Portada Principal"

# 3. Crear el directorio base del manual y su página de inicio
mkdir -p "$BASE_DIR"
create_mdx "$BASE_DIR/index.mdx" "Manual de Usuario: Índice"

# 4. Crear los archivos Módulo-01 al Módulo-04 (Archivos sueltos o carpetas con index)
create_mdx "$BASE_DIR/01-introduccion.mdx" "1. Introducción al Sistema"

# Módulo 02: Requisitos
mkdir -p "$BASE_DIR/02-requisitos"
create_mdx "$BASE_DIR/02-requisitos/index.mdx" "2. Requisitos del Sistema"

# Módulo 03: Instalación
mkdir -p "$BASE_DIR/03-instalacion"
create_mdx "$BASE_DIR/03-instalacion/index.mdx" "3. Guía de Instalación"

# Módulo 04: Interfaz
mkdir -p "$BASE_DIR/04-interfaz"
create_mdx "$BASE_DIR/04-interfaz/index.mdx" "4. Descripción de la Interfaz"

# 5. Crear la sección 05-caracteristicas y sus subsecciones (Tareas y Recompensas)
FEATURE_DIR="$BASE_DIR/05-caracteristicas"
mkdir -p "$FEATURE_DIR"
create_mdx "$FEATURE_DIR/index.mdx" "5. Funciones y Características Principales"

# Subsección: Tareas
mkdir -p "$FEATURE_DIR/tareas"
create_mdx "$FEATURE_DIR/tareas/index.mdx" "5.1. Crear Tareas (con Video)"

# Subsección: Recompensas
mkdir -p "$FEATURE_DIR/recompensas"
create_mdx "$FEATURE_DIR/recompensas/index.mdx" "5.2. Crear Recompensas (con Video)"

# 6. Crear los archivos Módulo-06 al Módulo-08
# Módulo 06: Solución de Problemas
mkdir -p "$BASE_DIR/06-solucion"
create_mdx "$BASE_DIR/06-solucion/index.mdx" "6. Solución de Problemas (Troubleshooting)"

# Módulo 07: Mantenimiento
mkdir -p "$BASE_DIR/07-mantenimiento"
create_mdx "$BASE_DIR/07-mantenimiento/index.mdx" "7. Mantenimiento y Actualizaciones"

# Módulo 08: Soporte
mkdir -p "$BASE_DIR/08-soporte"
create_mdx "$BASE_DIR/08-soporte/index.mdx" "8. Soporte Técnico"

# 7. Crear la sección de Anexos
ANEXO_DIR="$BASE_DIR/anexos"
mkdir -p "$ANEXO_DIR"
create_mdx "$ANEXO_DIR/index.mdx" "9. Anexos"
create_mdx "$ANEXO_DIR/glosario.mdx" "9.1. Glosario de Términos"
create_mdx "$ANEXO_DIR/apendices.mdx" "9.2. Apéndices Técnicos"


echo "--------------------------------------------------------"
echo "¡Estructura de Starlight creada exitosamente!"
echo "Ahora puedes empezar a editar los archivos .mdx."