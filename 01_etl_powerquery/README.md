# ⚙️ Módulo ETL: Limpieza, Transformación y Normalización (Power Query)

Este módulo documenta el flujo de trabajo de Extracción, Transformación y Carga (ETL) desarrollado en **Microsoft Power Query**. El objetivo principal fue reestructurar los datos financieros y operacionales del sector papelero en Colombia para hacerlos compatibles con un **Modelo Relacional en MySQL (1NF / 3NF)**.

---

## 📌 1. Origen y Declaración de los Datos

* **Fuente de Información:** Datos financieros, comerciales y de gestión operacional pertenecientes a empresas del sector de **Pulpa, Papel y Cartón en Colombia** (período 2023 - 2025).
* **Origen de los Reportes:** Los datos crudos provienen de estados financieros públicos y reportes de desempeño sectorial (Superintendencia de Sociedades / informes de la ANDI / bases de inteligencia comercial sectorial).
* **Estado Original:** Archivos independientes en formato Excel (`.xlsx`) estructurados de manera **horizontal (*wide data*)**, donde cada año y cada ranking de desempeño se presentaban como columnas independientes, generando redundancia e imposibilitando la ejecución de consultas analíticas directas en SQL.

---

## 📸 2. Evidencia Visual del Proceso (Caso de Estudio)

Para ilustrar el proceso sin saturar la documentación, tomamos como **caso de estudio** la transformación de la tabla de datos de **Indicadores Financieros / Comerciales**.

### 🔴 Antes: Formato Horizontal (*Wide Format*)
En el archivo de Excel original, los datos contenían encabezados desalineados, columnas auxiliares de posiciones en ranking (`R2025`, `R2024`, `R2023`) y los años distribuidos en columnas contiguas:

![Antes - Archivo Original en Excel](img/antes_excel_wide.png)

> **Problema técnico:** La estructura violaba la Primera Forma Normal (\\(\text{1NF}\\)). Para agregar un nuevo año se requería modificar la estructura de la base de datos (*Schema Drift*), y resultaba imposible calcular promedios temporales o agrupaciones sin escribir código SQL complejo y poco eficiente.

---

### 🟢 Después: Formato Vertical Normalizado (*Long Format*)
Tras aplicar el flujo de transformación y la **anulación de la dinamización de columnas (*Unpivot*)** en Power Query, la información se reorganizó en una matriz limpia y atómica `(NIT, RazonSocial, anio, valor_indicador)`:

![Después - Datos Procesados en Power Query](img/despues_powerquery_long.png)

> **Resultado:** Cada fila representa una observación única por empresa y año. Esta estructura permite indexar por `NIT` y `anio`, establecer claves primarias compuestas y realizar uniones (*joins*) inmediatas en MySQL.

---

## 🛠️ 3. Paso a Paso de la Transformación en Power Query

El procedimiento aplicado en el Editor de Power Query siguió esta secuencia técnica rigurosa:

```text
[ Libro Excel Crudo (.xlsx) ]
           │
           ▼
[ 1. Importación y Selección de Hoja ] ──► Carga de la tabla base al motor de Power Query.
           │
           ▼
[ 2. Promoción de Encabezados ] ─────────► "Usar la primera fila como encabezado" para alinear variables.
           │
           ▼
[ 3. Depuración de Columnas ] ───────────► Eliminación manual de columnas irrelevantes (ej. R2025, R2024).
           │
           ▼
[ 4. Anulación de Dinamización ] ───────► Selección de NIT y Razón Social -> "Anular dinamización de otras columnas".
           │
           ▼
[ 5. Estandarización de Atributos ] ────► Renombrado de 'Atributo' a 'anio' y 'Valor' al indicador específico.
           │
           ▼
[ 6. Tipado de Datos Estricto ] ─────────► NIT (Texto), anio (Entero Int64), Indicador (Decimal / Flotante).
           │
           ▼
[ 7. Exportación a CSV (UTF-8) ] ────────► Generación de archivos planos sin problemas de codificación.

