# analisis-financiero-operativo-sector-papelero-colombia
Análisis financiero y operativo del sector papelero colombiano mediante ETL con Power Query, modelado de datos relacional en MySQL y consultas avanzadas en SQL

<!-- ========================================== -->
<!-- 1. CONTEXTO DEL NEGOCIO Y PROBLEMÁTICA     -->
<!-- ========================================== -->
# 📊 Análisis Estratégico y Financiero del Sector Pulpa y Papel en Colombia (2014 - 2025)

> **Contexto de Industria:** La industria de pulpa y papel en Colombia es un motor clave para los sectores de empaque y la industria grafica. Sin embargo, enfrenta desafíos macroeconómicos complejos: alta volatilidad en precios de insumos, presiones en cadenas de suministro globales, transiciones hacia fibras recicladas/sostenibles y fluctuaciones en la demanda nacional.

---

<!-- ========================================== -->
<!-- 2. PREGUNTAS NEURÁLGICAS DE NEGOCIO        -->
<!-- ========================================== -->
## ❓ Preguntas Neurálgicas para la Toma de Decisiones

Para orientar el procesamiento de datos y la analítica exploratoria (EDA), el proyecto responde a cuatro ejes de preguntas críticas articuladas en **4 Pilares Analíticos**:

### 📈 1. Escala y Crecimiento (Salud Comercial)
* **¿Cómo está distribuida la concentración del mercado?** ¿El volumen de ventas se concentra en un grupo reducido de competidores (*Top Players*) o existe una participación diversificada?
* **¿Qué tan sostenible es la rentabilidad operativa?** ¿Existe una correlación directa entre el volumen de ventas y la capacidad de mantener márgenes EBITDA saludables?

### 🔄 2. Eficiencia Operativa y Liquidez (Ciclo de Caja)
* **¿Qué tan eficiente es la conversión de efectivo en el sector?** ¿Cuántos días tarda el sector en promediar su **Ciclo Operativo** (Días de Inventario + Días de Cartera - Días de Proveedores)?
* **¿Existen cuellos de botella en la cartera o el inventario?** ¿Qué empresas presentan un descalce entre el tiempo de cobro a clientes y el compromiso de pago con proveedores?

### 🛡️ 3. Riesgo y Solvencia (Estabilidad Financiera)
* **¿Cuál es el nivel de exposición al riesgo de quiebra?** Al calcular el indicador **Altman Z-Score**, ¿qué porcentaje de empresas se ubica en Zona de Peligro ($Z < 1.81$)?
* **¿Tienen las empresas capital de trabajo suficiente?** ¿Cuántas compañías operan con déficit de liquidez (Capital de Trabajo $< 0$) para cubrir sus operaciones de corto plazo?

### 🌐 4. Comercio Exterior (Dependencia Internacional)
* **¿Cuál es la balanza comercial del sector?** ¿El sector es eminentemente importador de materia prima/insumos o tiene una vocación exportadora fuerte en la región?
* **¿Cómo impacta la volatilidad cambiaría?** ¿Las empresas con mayor volumen de importación CIF presentan mayores presiones en sus márgenes EBITDA?

---

<!-- ========================================== -->
<!-- 3. MARCO DE TOMA DE DECISIONES            -->
<!-- ========================================== -->
## 🎯 Marco de Impacto y Toma de Decisiones

El resultado de este proyecto proporciona insumos cuantitativos directamente accionables para:

| Perfil de Decisor | Aplicación Práctica del Análisis |
| :--- | :--- |
| **Banca y Entidades de Crédito** | Evaluación de riesgo crediticio y perfilamiento de tasa de interés según el Z-Score y nivel de endeudamiento. |
| **Proveedores de Insumos / B2B** | Establecimiento de cupos de crédito comerciales basados en los días de rotación de cartera y capital de trabajo. |
| **Inversionistas y Directivos** | Identificación de oportunidades de adquisición o alianzas estratégicas en empresas con alta eficiencia operativa. |
| **Gremios del Sector (ANDI)** | Monitoreo macroeconómico del desempeño de la industria y formulación de políticas de fomento. |

## ⚙️ Arquitectura ETL & Transformación de Datos (Power Query)

El mayor desafío técnico inicial fue la **desnormalización de los datos de origen**. Los estados financieros e indicadores venían en archivos independientes con estructura horizontal (*wide format*), mezclando variables de ranking con años en columnas dinámicas.

```text
[ Archivos XLS Horizontales ] 
         │
         ├── 1. Promoción de Encabezados
         ├── 2. Filtrado y Eliminación de Columnas de Ranking (R2025, R2024...)
         ├── 3. Selección de Identificadores (NIT, Razón Social)
         ├── 4. Anulación de Dinamización ("Unpivot Other Columns")
         └── 5. Estandarización de Tipos de Datos (NIT como Text, Valores como Float/Int)
         │
[ CSVs Verticales Estandarizados (nit, anio, indicador) ]
```

## 🐬 Modelo de Datos Relacional (MySQL)
Se diseñó una arquitectura centrada en la entidad de negocio razon social, estructurando 1 Tabla (empresa) donde esta información general de cada empresa y 4 Tablas consolidadas divididas por pilares analíticos:


```text
                       ┌─────────────────────────┐
                       │        EMPRESAS         │ (Tabla Empresa)
                       ├─────────────────────────┤
                       │ PK  nit                 │
                       │     razon_social        │
                       │     otros atributos     │
                       └────────────┬────────────┘
                                    │
           ┌────────────────────────┼────────────────────────┬────────────────────────┐
           │ (1:N)                  │ (1:N)                  │ (1:N)                  │ (1:N)
           ▼                        ▼                        ▼                        ▼
┌──────────────────────┐ ┌──────────────────────┐ ┌──────────────────────┐ ┌──────────────────────┐
│  ESCALA_CRECIMIENTO  │ │ EFI_LIQUIDEZ         │ │   RIESGO_SOLVENCIA   │ │   COMERCIO_EXTERIOR  │
├──────────────────────┤ ├──────────────────────┤ ├──────────────────────┤ ├──────────────────────┤
│ PK,FK1 nit           │ │ PK,FK1 nit           │ │ PK,FK1 nit           │ │ PK,FK1 nit           │
│ PK     anio          │ │ PK     anio          │ │ PK     anio          │ │ PK     anio          │
│        ventas        │ │        ciclo_op      │ │        cap_trabajo   │ │        exp_fob_usd   │
│        crec_ventas   │ │        rot_cartera   │ │        endeudamiento │ │        imp_cif_usd   │
│        margen_ebitda │ │        rot_inventario│ │        z_score       │ └──────────────────────┘
│        rent_operativa│ │        rot_proveedor │ └──────────────────────┘
└──────────────────────┘ └──────────────────────┘
```
