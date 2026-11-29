# Procesamiento y Optimización de Imágenes Satelitales

**Optimización y Heurística | Proyecto Universitario | MATLAB**

![MATLAB](https://img.shields.io/badge/MATLAB-Procesamiento%20de%20Imágenes-orange)
![Sentinel-2](https://img.shields.io/badge/Datos-Sentinel--2-blue)
![Estado](https://img.shields.io/badge/Estado-Completado-brightgreen)
![Universidad](https://img.shields.io/badge/Universidad-ULPGC-green)

## Descripción del proyecto

Este repositorio alberga un proyecto educativo que se enfoca en el análisis y mejora de imágenes satelitales utilizando métodos de optimización y heurística, empleando imágenes multiespectrales del satélite Sentinel-2 junto con la plataforma de programación MATLAB.

El área de estudio elegida se ubica en Telde, Gran Canaria (Canarias, España), e incluye zonas urbanas, áreas verdes, costas y cuerpos de agua.

El proyecto integra técnicas de teledetección, análisis digital de imágenes y estrategias de optimización para investigar cómo diversas configuraciones de parámetros afectan la identificación y clasificación de diferentes superficies.

La meta fundamental es crear una metodología que sea reproducible para el procesamiento de imágenes satelitales, formular un problema de optimización y evaluar varias estrategias de solución a través de experimentos computacionales.

---

## Objetivos

Los objetivos principales de esta iniciativa son:

1. Obtener y preparar imágenes multiespectrales del satélite Sentinel-2.
2. Visualizar las imágenes satelitales mediante composiciones RGB.
3. Identificar píxeles válidos y descartar datos no confiables.
4. Calcular índices espectrales para el análisis de vegetación, masas de agua y superficies edificadas.
5. Definir un problema de optimización vinculado a la clasificación de superficies.
6. Implementar y comparar diferentes algoritmos de optimización heurística.
7. Evaluar la calidad de las soluciones, la eficiencia en el uso de recursos computacionales y la solidez de los métodos.
8. Analizar los hallazgos y extraer conclusiones fundamentadas.

---

## Zona de estudio y datos utilizados

**Localización:** Telde, Gran Canaria, Islas Canarias.

**Satélite:** Sentinel-2

**Sensor:** Multispectral Instrument (MSI)

**Fecha de adquisición:** 28 de septiembre de 2026

**Fuente de datos:** Copernicus Data Space Ecosystem

**Entorno de desarrollo:** MATLAB

La zona seleccionada presenta diferentes tipos de cobertura terrestre, lo que permite estudiar el comportamiento de los índices espectrales en distintos entornos.

### Bandas espectrales utilizadas

| Banda | Descripción | Resolución original |
|---|---|---|
| B02 | Azul | 10 m |
| B03 | Verde | 10 m |
| B04 | Rojo | 10 m |
| B08 | Infrarrojo cercano (NIR) | 10 m |
| B11 | Infrarrojo de onda corta (SWIR) | 20 m |

Las bandas exportadas se trabajan sobre una cuadrícula común de 10 metros. Esto no implica que la banda B11 adquiera mayor detalle espacial que su resolución original.

---

## Metodología

El desarrollo del proyecto se organiza en varias etapas.

### 1. Adquisición y preprocesamiento

Las imágenes satelitales son obtenidas del navegador de datos de Copernicus.

Luego, las bandas seleccionadas se importan a MATLAB para llevar a cabo:

- Lectura de archivos TIFF.
- Verificación de dimensiones.
- Detección de píxeles sin datos válidos.
- Creación de una máscara de validez.
- Preparación de las bandas para su análisis.

### 2. Visualización RGB

Se crea una composición en color natural utilizando las siguientes bandas:

- Canal rojo: B04.
- Canal verde: B03.
- Canal azul: B02.

Esta representación facilita la interpretación visual del área de estudio y la identificación de elementos geográficos

### 3. Cálculo de índices espectrales

Se calculan tres índices espectrales.

**NDVI — Índice de Vegetación de Diferencia Normalizada**

NDVI = (B08 - B04) / (B08 + B04)

Permite analizar la presencia y el estado relativo de la vegetación.

**NDWI — Índice de Agua de Diferencia Normalizada**

NDWI = (B03 - B08) / (B03 + B08)

Se utiliza para resaltar superficies de agua.

**NDBI — Índice de Áreas Construidas de Diferencia Normalizada**

NDBI = (B11 - B08) / (B11 + B08)

Se emplea para analizar superficies construidas, aunque otros tipos de cobertura pueden presentar valores similares.

### 4. Formulación del problema de optimización

La etapa siguiente implica la definición de un problema de optimización vinculado a los umbrales de clasificación que se derivan de los índices espectrales.

Se explorarán diversas estrategias para identificar cuál configuración produce mejores resultados.

Los algoritmos candidatos incluyen:

- **Optimización por Enjambre de Partículas (PSO)**: técnica de optimización.
- **Recocido Simulado (SA)**: método de simulación.
- **Evolución Diferencial (DE)**: aproximación evolutiva.

La elección final de los algoritmos y la función objetivo se llevará a cabo durante el desarrollo de esta fase.

### 5. Evaluación experimental

Se planificarán experimentos para contrastar los métodos seleccionados a través de:

- El valor de la función objetivo.
- La rapidez de convergencia.
- El tiempo necesario para la ejecución.
- La estabilidad entre ejecuciones independientes.
- La sensibilidad a los parámetros.
- La calidad de la clasificación, en caso de contar con datos de referencia apropiados.

Se incluirán métodos de referencia para proporcionar un contexto a los resultados.

---

## Estructura del repositorio

```text
Satellite-imagery-processing/
│
├── data/
│   ├── B02.tiff
│   ├── B03.tiff
│   ├── B04.tiff
│   ├── B08.tiff
│   └── B11.tiff
│
├── src/
│   ├── cargar_visualizar.m
│   └── [algoritmos de optimización pendientes]
│
├── results/
│   ├── rgb.png
│   ├── valid_mask.png
│   ├── ndvi.png
│   ├── ndwi.png
│   └── ndbi.png
│
├── docs/
│   └── [memoria y documentación pendientes]
│
├── main.m
└── README.md
```

*Esta estructura representa la organización prevista. Algunos archivos todavía están pendientes de incorporación.*

---

## Estado actual del proyecto

### Fase 1. Procesamiento inicial

- [x] Establecimiento del repositorio en GitHub.
- [x] Elección de la región de estudio.
- [x] Adquisición de imágenes de Sentinel-2.
- [x] Carga de las bandas en MATLAB.
- [x] Creación de la composición RGB.
- [x] Generación de la máscara de píxeles válidos.
- [x] Cálculo del NDVI.
- [x] Cálculo del NDWI.
- [x] Cálculo del NDBI.

### Fase 2. Optimización

- [ ] Definición matemática del problema.
- [ ] Elaboración de la función objetivo.
- [ ] Selección de algoritmos.
- [ ] Implementación en MATLAB.
- [ ] Realización de pruebas de funcionamiento.
      
### Fase 3. Experimentación

- [ ] Diseño de experimentos.
- [ ] Ejecución de los algoritmos.
- [ ] Comparación de resultados.
- [ ] Análisis estadístico.
- [ ] Estudio de la convergencia.
- [ ] Análisis de sensibilidad.

### Fase 4. Documentación

- [ ] Interpretación de resultados.
- [ ] Redacción de la memoria científica.
- [ ] Elaboración de conclusiones.
- [ ] Preparación de la presentación final.

---

## Herramientas y tecnologías

**MATLAB:** procesamiento de imágenes, operaciones matriciales, implementación de algoritmos y análisis experimental.

**Sentinel-2:** adquisición de información multiespectral de la superficie terrestre.

**Copernicus Data Space Ecosystem:** plataforma utilizada para obtener las imágenes satelitales.

**GitHub:** almacenamiento del código, control de versiones y colaboración entre integrantes del grupo.

---

## Resultados esperados

Para el término del proyecto se aspira a contar con:

1. Un protocolo replicable para el procesamiento de imágenes multiespectrales.
2. Visualizaciones gráficas de la área de investigación.
3. Cartografía de índices espectrales.
4. Una formulación matemática del desafío de optimización.
5. Implementaciones operativas de los algoritmos elegidos.
6. Resultados experimentales que sean comparables.
7. Un análisis sobre la eficiencia, calidad y restricciones de cada técnica.
8. Un informe científico que registre el trabajo llevado a cabo.

---

## Fuente de datos

Las imágenes utilizadas proceden de [Copernicus Data Space Ecosystem](https://dataspace.copernicus.eu/), plataforma de acceso a los datos del programa europeo Copernicus.

---

## Autores

Proyecto desarrollado en grupo para la asignatura de **Optimización y Heurística**.

**Grado en Ciencia e Ingeniería de Datos**

**Universidad de Las Palmas de Gran Canaria (ULPGC)**

Curso académico 2026–2027.

---

## Estado del proyecto

**En desarrollo — Octubre de 2026**

Actualmente se ha completado la etapa inicial de carga, visualización y cálculo de índices espectrales.

Las siguientes etapas se centrarán en formular el problema de optimización, implementar los algoritmos seleccionados y desarrollar el estudio experimental comparativo.

---

## Actualización del proyecto — Noviembre de 2026

Tras completar las etapas iniciales de adquisición, preprocesamiento y cálculo de índices espectrales, se ha finalizado la implementación de los algoritmos de optimización, la experimentación, la evaluación de resultados y la integración del proyecto.

### Formulación definitiva del problema de optimización

El problema se ha formulado como una tarea de agrupamiento no supervisado mediante la optimización de centroides en un espacio de características espectrales.

Cada píxel válido se representa mediante tres características:

- NDVI.
- NDWI.
- NDBI.

Las características se estandarizan mediante su media y desviación estándar para evitar diferencias de escala.

La configuración experimental utilizada es la siguiente:

| Característica | Valor |
|---|---:|
| Dimensiones de la imagen | 266 × 487 píxeles |
| Píxeles totales | 129 542 |
| Píxeles válidos clasificados | 26 837 |
| Píxeles utilizados para la optimización | 3 000 |
| Número de grupos (K) | 4 |
| Características por píxel | 3 |
| Variables de decisión | 12 |
| Ejecuciones independientes por algoritmo | 10 |

La función objetivo busca minimizar la dispersión de los píxeles respecto a sus centroides, incorporando una penalización por la existencia de grupos vacíos.

Cada píxel se asigna al centroide más próximo mediante la distancia euclídea.

Una vez obtenidos los centroides óptimos, estos se aplican al conjunto completo de píxeles válidos para generar el mapa de segmentación.

### Algoritmos implementados

#### Recocido Simulado (SA)

Simulated Annealing es una técnica de optimización metaheurística inspirada en el proceso físico de recocido de materiales.

El algoritmo explora soluciones vecinas y permite aceptar probabilísticamente soluciones peores para reducir la posibilidad de quedar atrapado en mínimos locales.

La probabilidad de aceptación de una solución peor viene dada por:

$$P = e^{-\Delta J/T}$$

La temperatura disminuye mediante un esquema de enfriamiento geométrico:

$$T_{k+1} = \alpha T_k$$

Configuración original:

| Parámetro | Valor |
|---|---:|
| Temperatura inicial | 1 |
| Temperatura mínima | 0.001 |
| Factor de enfriamiento | 0.98 |
| Iteraciones por temperatura | 30 |
| Paso de perturbación | 0.15 |
| Coeficiente de penalización | 2 |

#### Optimización por Enjambre de Partículas (PSO)

Particle Swarm Optimization es un algoritmo de optimización basado en poblaciones e inspirado en el comportamiento colectivo.

Cada partícula representa una solución candidata formada por cuatro centroides.

Las partículas actualizan sus posiciones considerando:

- Su velocidad actual.
- Su mejor solución individual.
- La mejor solución global encontrada por el enjambre.

El algoritmo permite combinar la exploración del espacio de búsqueda con la explotación de las mejores soluciones encontradas.

#### Evolución Diferencial (DE)

Differential Evolution es un algoritmo evolutivo diseñado para resolver problemas de optimización continua.

El procedimiento se basa en tres operaciones fundamentales:

- Mutación.
- Cruce.
- Selección.

Mediante estas operaciones se generan nuevas soluciones candidatas a partir de las diferencias entre individuos de la población.

#### K-means

Se incorpora K-means como método de referencia para evaluar si los algoritmos metaheurísticos aportan mejoras respecto a una técnica convencional de agrupamiento.

El algoritmo alterna entre la asignación de los píxeles al centroide más próximo y la actualización de los centroides.

---

## Evaluación experimental

### Métricas de evaluación

Para evaluar la calidad de las soluciones obtenidas se utilizan las siguientes métricas:

| Métrica | Descripción |
|---|---|
| Coste penalizado de la muestra | Valor de la función objetivo durante la optimización |
| Coste total | Coste sobre todos los píxeles válidos |
| Coste fuera de muestra | Coste sobre los píxeles no utilizados durante la optimización |
| Silhouette | Cohesión y separación entre grupos |
| Davies-Bouldin | Relación entre dispersión interna y separación de grupos |
| Separación mínima | Distancia mínima entre centroides |
| Grupos vacíos | Número de grupos sin píxeles asignados |
| Tiempo de ejecución | Coste computacional temporal |
| Desviación estándar | Variabilidad entre ejecuciones |

Los valores inferiores de la función objetivo y del índice Davies-Bouldin son preferibles.

Por el contrario, valores superiores del coeficiente Silhouette indican generalmente una mejor cohesión y separación entre grupos.

El coeficiente Silhouette se calcula utilizando una muestra común de 3 000 píxeles externos a la muestra de optimización.

### Evaluación global de la segmentación

| Algoritmo | Coste muestra | Coste total | Coste fuera de muestra | Silhouette | Davies-Bouldin | Separación mínima | Grupos vacíos |
|---|---:|---:|---:|---:|---:|---:|---:|
| SA | 0.64988 | 0.64686 | 0.64648 | 0.64890 | 0.65050 | 2.6652 | 0 |
| PSO | 0.64819 | 0.64661 | 0.64641 | 0.64801 | 0.65294 | 2.6607 | 0 |
| DE | 0.68444 | 0.68984 | 0.69052 | 0.64820 | 0.65234 | 2.6866 | 0 |
| K-means | 0.64819 | 0.64661 | 0.64641 | 0.64801 | 0.65294 | 2.6607 | 0 |

Los resultados muestran que:

- PSO y K-means obtienen los menores costes registrados.
- SA obtiene el mayor coeficiente Silhouette.
- SA presenta el menor índice Davies-Bouldin.
- DE obtiene la mayor separación mínima entre centroides.
- Todos los métodos generan cuatro grupos no vacíos.
- Los resultados de PSO y K-means coinciden con la precisión numérica mostrada.

---

## Análisis de robustez

Se realizaron diez ejecuciones independientes de cada algoritmo metaheurístico utilizando diferentes semillas aleatorias.

El objetivo de este análisis es evaluar la estabilidad de los algoritmos y su dependencia respecto a la inicialización aleatoria.

| Algoritmo | Mejor coste | Coste medio | Desviación estándar | Peor coste |
|---|---:|---:|---:|---:|
| SA | 0.64988 | 0.75704 | 0.17143 | 1.00614 |
| PSO | 0.64819 | 0.71705 | 0.15016 | 1.08560 |
| DE | 0.68444 | 0.75963 | 0.09840 | 0.99643 |

A partir de estos resultados se observa que:

- PSO obtiene el menor coste medio en los experimentos originales.
- DE presenta la menor desviación estándar.
- SA consigue soluciones competitivas, aunque presenta una mayor variabilidad entre ejecuciones.

Los experimentos originales no utilizan exactamente el mismo presupuesto de evaluaciones de la función objetivo. Por este motivo, sus resultados deben interpretarse teniendo en cuenta dicha diferencia.

### Mejor resultado de Recocido Simulado

La mejor ejecución de SA se obtuvo utilizando la semilla aleatoria número 4.

| Característica | Resultado |
|---|---:|
| Mejor semilla | 4 |
| Mejor coste | 0.649880 |
| Píxeles clasificados | 26 837 |
| Grupos obtenidos | 4 |
| Grupos vacíos | 0 |

La distribución de los píxeles clasificados es la siguiente:

| Grupo | Porcentaje de píxeles |
|---|---:|
| Grupo 1 | 75.102 % |
| Grupo 2 | 4.960 % |
| Grupo 3 | 8.455 % |
| Grupo 4 | 11.484 % |

Los cuatro grupos contienen píxeles válidos. Las pequeñas diferencias respecto al 100 % se deben al redondeo.

---

## Análisis de sensibilidad

Se realizó un análisis de sensibilidad para estudiar la influencia de los hiperparámetros sobre la calidad y estabilidad de las soluciones.

Para garantizar una comparación más homogénea, se estableció un presupuesto común de 6 000 evaluaciones de la función objetivo.

### Diseño experimental

| Característica | Valor |
|---|---:|
| Algoritmos analizados | 3 |
| Configuraciones por algoritmo | 5 |
| Configuraciones totales | 15 |
| Ejecuciones por configuración | 10 |
| Ejecuciones totales | 150 |
| Presupuesto de evaluaciones | 6 000 |

### Parámetros analizados

| Algoritmo | Parámetros |
|---|---|
| SA | Factor de enfriamiento y paso de perturbación |
| PSO | Peso de inercia y número de partículas |
| DE | Factor de mutación y probabilidad de cruce |

### Resultados del análisis de sensibilidad

| Algoritmo | Parámetro | Valor | Mejor coste | Coste medio | Desviación estándar |
|---|---|---:|---:|---:|---:|
| SA | Base | — | 0.68577 | 0.97678 | 0.12499 |
| SA | alpha | 0.95 | 0.64929 | 0.65027 | 0.00074274 |
| SA | alpha | 0.99 | 1.00100 | 1.47130 | 0.38120 |
| SA | paso | 0.05 | 0.73734 | 1.11360 | 0.25256 |
| SA | paso | 0.30 | 0.66979 | 0.81355 | 0.34505 |
| PSO | Base | — | 0.64819 | 0.71705 | 0.15016 |
| PSO | w | 0.40 | 0.64819 | 0.72732 | 0.16794 |
| PSO | w | 0.90 | 0.65448 | 0.69480 | 0.072181 |
| PSO | nParticulas | 20 | 0.64819 | 0.76366 | 0.18539 |
| PSO | nParticulas | 50 | 0.64819 | 0.64819 | 0.0000012619 |
| DE | Base | — | 0.68444 | 0.76102 | 0.097358 |
| DE | F | 0.50 | 0.64819 | 0.64819 | 0.00000092079 |
| DE | F | 1.00 | 0.72569 | 0.89248 | 0.12182 |
| DE | CR | 0.30 | 0.73570 | 0.82163 | 0.085633 |
| DE | CR | 0.60 | 0.67534 | 0.90191 | 0.14328 |

### Mejores configuraciones encontradas

| Algoritmo | Mejor configuración probada | Coste medio original | Coste medio mejorado | Mejora relativa |
|---|---|---:|---:|---:|
| SA | alpha = 0.95 | 0.97678 | 0.65027 | 33.43 % |
| PSO | 50 partículas | 0.71705 | 0.64819 | 9.60 % |
| DE | F = 0.5 | 0.76102 | 0.64819 | 14.83 % |

Las 150 ejecuciones finalizaron sin generar grupos vacíos.

Los resultados muestran que la selección de hiperparámetros tiene una influencia significativa sobre el rendimiento de los tres algoritmos.

En particular:

- SA mejora considerablemente su coste medio y estabilidad al utilizar un factor de enfriamiento de 0.95.
- PSO obtiene resultados más consistentes al aumentar el número de partículas a 50.
- DE mejora su rendimiento al reducir el factor de mutación a 0.5.

Estas configuraciones representan las mejores alternativas entre las estudiadas, sin garantizar que sean las configuraciones óptimas para cualquier conjunto de datos.

---

## Estructura actualizada del repositorio

```text
Satellite-imagery-processing/
│
├── data/
│   └── raw/
│       ├── Banda B02 (TIFF)
│       ├── Banda B03 (TIFF)
│       ├── Banda B04 (TIFF)
│       ├── Banda B08 (TIFF)
│       ├── Banda B11 (TIFF)
│       └── Scene Classification Map (TIFF)
│
├── src/
│   ├── Scripts de preprocesamiento
│   ├── Scripts de Simulated Annealing
│   ├── Scripts de Particle Swarm Optimization
│   ├── Scripts de Differential Evolution
│   ├── evaluacion_global.m
│   ├── comparacion_algoritmos.m
│   ├── baseline_kmeans.m
│   └── sensibilidad_algoritmos.m
│
├── results/
│   ├── robustez_sa.mat
│   ├── robustez_pso.mat
│   ├── robustez_de.mat
│   ├── Resultados experimentales CSV
│   ├── Visualizaciones RGB
│   ├── Mapas de índices espectrales
│   ├── Mapas de segmentación
│   ├── Gráficas de convergencia
│   ├── Resultados de evaluación global
│   ├── Resultados de comparación
│   └── Resultados de sensibilidad
│
├── main.m
└── README.md
```

La estructura anterior representa la organización actual por funcionalidades.

Los archivos TIFF conservan sus nombres originales, incluyendo la fecha de adquisición y la identificación de cada banda espectral.

---

## Instrucciones de ejecución

### Requisitos

- MATLAB o MATLAB Online.
- Funcionalidades de procesamiento de imágenes y agrupamiento utilizadas por los scripts.
- Archivos TIFF originales incluidos en `data/raw/`.
- Archivos MAT de robustez incluidos en `results/`.

### 1. Descargar el repositorio

```bash
git clone https://github.com/Paula2958/Satellite-imagery-processing.git
```

También es posible descargar el repositorio en formato ZIP desde GitHub y descomprimirlo.

### 2. Abrir el proyecto

Abrir MATLAB y establecer como directorio de trabajo la carpeta raíz del repositorio.

### 3. Verificar los archivos necesarios

```matlab
main('verificar')
```

Este modo comprueba la disponibilidad de los archivos necesarios para ejecutar el análisis.

### 4. Ejecutar el análisis estándar

```matlab
main
```

Este modo ejecuta:

- Evaluación global de la segmentación.
- Comparación de los algoritmos.
- Evaluación del método de referencia K-means.

### 5. Ejecutar el análisis completo

```matlab
main('completo')
```

Este modo ejecuta:

- Evaluación global de la segmentación.
- Comparación de los algoritmos.
- Evaluación de K-means.
- Análisis completo de sensibilidad.

La ejecución completa puede tardar varios minutos debido a las 150 ejecuciones correspondientes al análisis de sensibilidad.

Los resultados generados se almacenan automáticamente en la carpeta `results/`.

El archivo `main.m` utiliza los resultados de robustez previamente almacenados en los archivos MAT. Por tanto, no es necesario repetir todos los experimentos originales para ejecutar el análisis comparativo.

---

## Reproducibilidad experimental

Para facilitar la reproducción de los resultados se han utilizado:

- Semillas aleatorias controladas.
- Una muestra común de optimización.
- Normalización consistente de las características.
- Configuraciones experimentales almacenadas.
- Archivos MAT con los resultados de robustez.
- Archivos CSV con los resultados experimentales.
- Scripts automatizados de evaluación.
- Un punto de entrada centralizado mediante `main.m`.

La ejecución completa del proyecto ha sido verificada satisfactoriamente en MATLAB Online.

Las ejecuciones repetidas han reproducido los costes y las desviaciones estándar obtenidos anteriormente en el análisis de sensibilidad, presentando únicamente pequeñas variaciones en los tiempos de ejecución.

---

## Limitaciones del proyecto

Aunque los resultados obtenidos son satisfactorios, existen determinadas limitaciones que deben considerarse:

- El estudio se realiza sobre una única zona geográfica.
- Las imágenes corresponden a una única fecha de adquisición.
- La optimización se realiza sobre una muestra de los píxeles disponibles.
- Los índices espectrales no permiten identificar inequívocamente todos los tipos de cobertura terrestre.
- No se dispone de etiquetas de referencia independientes para validar la clasificación.
- Las métricas internas de agrupamiento no equivalen a una medida de precisión semántica.
- Los experimentos originales de robustez no comparten exactamente el mismo presupuesto computacional.
- Los tiempos de ejecución pueden variar según los recursos disponibles.
- El análisis de sensibilidad comprende un conjunto limitado de configuraciones.
- Las mejores configuraciones encontradas requieren validación adicional con nuevas semillas y conjuntos de datos.

Por tanto, los resultados deben interpretarse como una segmentación espectral no supervisada y no como una clasificación temática del terreno validada mediante datos de referencia externos.

---

## Conclusiones

El proyecto demuestra la aplicabilidad de los algoritmos de optimización metaheurística al procesamiento y segmentación de imágenes satelitales multiespectrales.

Los tres algoritmos implementados, SA, PSO y DE, han conseguido generar soluciones válidas mediante la optimización de centroides en un espacio de características formado por NDVI, NDWI y NDBI.

En los experimentos originales, PSO obtiene el menor coste medio, mientras que SA presenta resultados competitivos en las métricas internas de calidad de agrupamiento.

El análisis de sensibilidad demuestra que una selección adecuada de los hiperparámetros puede mejorar considerablemente la calidad y estabilidad de las soluciones.

Asimismo, la incorporación de K-means como método de referencia permite contextualizar los resultados obtenidos. Los experimentos realizados no demuestran una superioridad sistemática de las metaheurísticas frente a este método convencional para el problema estudiado.

En conjunto, el proyecto proporciona una metodología reproducible para estudiar la aplicación de técnicas de optimización y heurística al análisis de imágenes satelitales.

---

## Estado actualizado del proyecto

### Fase 1. Procesamiento inicial

- [x] Establecimiento del repositorio en GitHub.
- [x] Elección de la región de estudio.
- [x] Adquisición de imágenes Sentinel-2.
- [x] Carga de las bandas en MATLAB.
- [x] Creación de la composición RGB.
- [x] Generación de la máscara de píxeles válidos.
- [x] Cálculo del NDVI.
- [x] Cálculo del NDWI.
- [x] Cálculo del NDBI.

### Fase 2. Optimización

- [x] Definición matemática del problema.
- [x] Elaboración de la función objetivo.
- [x] Implementación de Simulated Annealing.
- [x] Implementación de Particle Swarm Optimization.
- [x] Implementación de Differential Evolution.
- [x] Realización de pruebas de funcionamiento.

### Fase 3. Experimentación

- [x] Diseño experimental.
- [x] Ejecución de los algoritmos.
- [x] Análisis de robustez.
- [x] Análisis estadístico.
- [x] Estudio de convergencia.
- [x] Evaluación global de la segmentación.
- [x] Comparación de resultados.
- [x] Implementación del método de referencia K-means.
- [x] Análisis de sensibilidad.
- [x] Evaluación con un presupuesto computacional común.

### Fase 4. Integración y reproducibilidad

- [x] Organización de los archivos del proyecto.
- [x] Integración de los scripts de evaluación.
- [x] Implementación del archivo main.m.
- [x] Verificación de los archivos necesarios.
- [x] Verificación de la ejecución estándar.
- [x] Verificación de la ejecución completa.
- [x] Comprobación de la reproducibilidad en MATLAB Online.

### Fase 5. Documentación

- [x] Interpretación de resultados.
- [x] Elaboración de conclusiones.
- [x] Actualización del README.
- [x] Documentación de las instrucciones de ejecución.
- [x] Redacción de la memoria científica final.
- [x] Preparación de la presentación final.

---


