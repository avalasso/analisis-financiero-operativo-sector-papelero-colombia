# analisis-financiero-operativo-sector-papelero-colombia
Análisis financiero y operativo del sector papelero colombiano mediante ETL con Power Query, modelado de datos relacional en MySQL y consultas avanzadas en SQL

<!-- ========================================== -->
<!-- 1. CONTEXTO DEL NEGOCIO Y PROBLEMÁTICA     -->
<!-- ========================================== -->
# 📊 Análisis Estratégico y Financiero del Sector Pulpa y Papel en Colombia (2014 - 2025)

> **Contexto de Industria:** La industria del papel y cartón en Colombia es un motor clave para el empaque, la logística y la sostenibilidad. Sin embargo, enfrenta desafíos macroeconómicos complejos: alta volatilidad en precios de insumos, presiones en cadenas de suministro globales, transiciones hacia fibras recicladas/sostenibles y fluctuaciones en la demanda nacional.

### 🚨 Planteamiento del Problema
Los datos financieros y operativos del sector se encontraban desestructurados en archivos independientes y con formatos horizontales (*wide data*), lo que impedía una visión holística de la salud financiera de las empresas. Para evaluar la resiliencia del sector y mitigar riesgos crediticios u operativos, se requiere transformar este volumen de información en un **Modelo de Datos Relacional en MySQL** que responda a preguntas estratégicas de negocio.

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
