/*
 Para evaluar la salud financiera del sector, su eficiencia operativa y la vulnerabilidad
 externa se agruparan los indicadores en 4 pilares que miden en conjunto rasgos especificos
 del sector
 */

USE pulpa_papel_colombia;

/*
 El pilar escala_crecimiento mide el tamaño de las empresas en el mercado 
 y la capacidad real de generar caja operativa a partir de sus ventas.
 */
CREATE TABLE escala_crecimiento AS 
WITH anios_unicos AS (
-- 1. Extraer todos los años de las tablas que conforman el pilar
	SELECT DISTINCT anio FROM ventas
    UNION 
    SELECT DISTINCT anio FROM crecimiento_ventas
    UNION
    SELECT DISTINCT anio FROM margen_ebitda
    UNION
    SELECT DISTINCT anio FROM rentabilidad_operativa
    ),
    base_empresa_anio AS (
    -- 2. Crear toda la matrix completa (Todas las empresas x Todos los años)
		SELECT e.nit , a.anio
        FROM empresas e
        CROSS JOIN anios_unicos a
        )
	-- Une los indicadores a la matriz base
    SELECT
    b.nit,
    b.anio,
    v.ventas,
    cv.crecimiento_ventas,
    me.margen_ebitda,
    ro.rentabilidad_operativa
    FROM base_empresa_anio b
    LEFT JOIN ventas v 
    ON b.nit = v.nit AND b.anio = v.anio
    LEFT JOIN crecimiento_ventas cv 
    ON b.nit = cv.nit AND b.anio = cv.anio
    LEFT JOIN margen_ebitda me 
    ON b.nit = me.nit AND b.anio = me.anio
    LEFT JOIN rentabilidad_operativa ro 
    ON b.nit = ro.nit AND b.anio = ro.anio;
    
/*
 El pilar riesgo_solvencia es clave en finanzas corporativas, sus indicadores
 son un insumo base para predecir riesgo de quiebra o reorganización.
 */   
CREATE TABLE riesgo_solvencia AS 
WITH anios_unicos AS (
-- 1. Extraer todos los años de las tablas que conforman el pilar
	SELECT DISTINCT anio FROM capital_trabajo
    UNION 
    SELECT DISTINCT anio FROM endeudamiento
    UNION
    SELECT DISTINCT anio FROM z_score
    ),
    base_empresa_anio AS (
    -- 2. Crear toda la matrix completa (Todas las empresas x Todos los años)
		SELECT e.nit , a.anio
        FROM empresas e
        CROSS JOIN anios_unicos a
        )
	-- Une los indicadores a la matriz base
    SELECT
    b.nit,
    b.anio,
    cp.capital_trabajo,
    en.endeudamiento,
    zc.z_score
    FROM base_empresa_anio b
    LEFT JOIN capital_trabajo cp 
    ON b.nit = cp.nit AND b.anio = cp.anio
    LEFT JOIN endeudamiento en 
    ON b.nit = en.nit AND b.anio = en.anio
    LEFT JOIN z_score zc 
    ON b.nit = zc.nit AND b.anio = zc.anio;
    
/*
 El pilar eficiencia liquidez agrupa los indicadores que permiten evaluar
 cuántos días tarda el sector en convertir inventario en efectivo y como financia su
 operacion diaria
 */    
CREATE TABLE eficiencia_liquidez AS 
WITH anios_unicos AS (
-- 1. Extraer todos los años de las tablas que conforman el pilar
	SELECT DISTINCT anio FROM ciclo_operativo
    UNION 
    SELECT DISTINCT anio FROM rotacion_cartera
    UNION
    SELECT DISTINCT anio FROM rotacion_inventarios
    UNION
    SELECT DISTINCT anio FROM rotacion_proveedores
    ),
    base_empresa_anio AS (
    -- 2. Crear toda la matrix completa (Todas las empresas x Todos los años)
		SELECT e.nit , a.anio
        FROM empresas e
        CROSS JOIN anios_unicos a
        )
	-- Une los indicadores a la matriz base
    SELECT
    b.nit,
    b.anio,
    co.ciclo_operativo,
    rc.rotacion_cartera,
    ri.rotacion_inventarios,
    rp.rotacion_proveedores
    FROM base_empresa_anio b
    LEFT JOIN ciclo_operativo co 
    ON b.nit = co.nit AND b.anio = co.anio
    LEFT JOIN rotacion_cartera rc 
    ON b.nit = rc.nit AND b.anio = rc.anio
    LEFT JOIN rotacion_inventarios ri 
    ON b.nit = ri.nit AND b.anio = ri.anio
    LEFT JOIN rotacion_proveedores rp
    ON b.nit = rp.nit AND b.anio = rp.anio;
    
 /*
 El pilar comercio_exterior mide la exposición de cada empresa a la tasa de cambio (dólar), 
 fletes internacionales y materias primas importadas.
 */    
CREATE TABLE comercio_exterior AS 
WITH anios_unicos AS (
-- 1. Extraer todos los años de las tablas que conforman el pilar
	SELECT DISTINCT anio FROM exportaciones_fob_usd
    UNION 
    SELECT DISTINCT anio FROM importaciones_cif_usd
    ),
    base_empresa_anio AS (
    -- 2. Crear toda la matrix completa (Todas las empresas x Todos los años)
		SELECT e.nit , a.anio
        FROM empresas e
        CROSS JOIN anios_unicos a
        )
	-- Une los indicadores a la matriz base
    SELECT
    b.nit,
    b.anio,
    ex.exportaciones_fob_usd,
    im.importaciones_cif_usd
    FROM base_empresa_anio b
    LEFT JOIN exportaciones_fob_usd ex 
    ON b.nit = ex.nit AND b.anio = ex.anio
    LEFT JOIN importaciones_cif_usd im 
    ON b.nit = im.nit AND b.anio = im.anio;
    
-- ESTABLECER LA RELACION ENTRE LAS TABLAS    
    
    -- 1. Definir Primary Key en la tabla maestra
ALTER TABLE empresas 
ADD PRIMARY KEY (nit);

-- 2. Definir Primary Key compuesta y Foreign Key en escala_crecimiento
ALTER TABLE escala_crecimiento 
ADD PRIMARY KEY (nit, anio),
ADD CONSTRAINT fk_escala_empresas FOREIGN KEY (nit) REFERENCES empresas(nit);

-- 3. Definir Primary Key compuesta y Foreign Key en eficiencia_liquidez
ALTER TABLE eficiencia_liquidez 
ADD PRIMARY KEY (nit, anio),
ADD CONSTRAINT fk_eficiencia_empresas FOREIGN KEY (nit) REFERENCES empresas(nit);

-- 4. Definir Primary Key compuesta y Foreign Key en riesgo_solvencia
ALTER TABLE riesgo_solvencia 
ADD PRIMARY KEY (nit, anio),
ADD CONSTRAINT fk_riesgo_empresas FOREIGN KEY (nit) REFERENCES empresas(nit);

-- 5. Definir Primary Key compuesta y Foreign Key en comercio_exterior
ALTER TABLE comercio_exterior 
ADD PRIMARY KEY (nit, anio),
ADD CONSTRAINT fk_comercio_empresas FOREIGN KEY (nit) REFERENCES empresas(nit);
    



    
    

