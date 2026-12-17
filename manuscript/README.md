# Demostración de un flujo de trabajo reproducible

Hola que tal?

Este repositorio acompaña al curso de ciencia abierta de la Universidad de La
Rioja (2026). Reproduce, con datos y código abiertos, un resultado del artículo:

> Goicoechea, C. y Perakakis, P. (2026). "How do you feel?" Direct valence
> measurement enables the detection of affect shift dynamics as powerful
> predictors of psychological well-being. *Affective Science*.
> <https://doi.org/10.1007/s42761-026-00382-9>

En el estudio alemán, 56 personas registraron cinco veces al día durante tres
semanas cómo se sentían, en una escala de valencia de 0 a 100. Calculamos para
cada una el ratio de cambios de afecto positivo a negativo (P2N) y la
relacionamos con su satisfacción con la vida y sus síntomas de depresión. Las
cifras coinciden con las publicadas.

## Cómo reproducirlo

Hace falta R (probado con R 4.6.0). El código usa solo R base, sin paquetes. Desde la raíz del repositorio:

```
Rscript code/01_p2n.R
Rscript code/02_wellbeing.R
```

## Qué hay en cada carpeta

| Carpeta o archivo | Contenido |
|---|---|
| `data/` | Datos de valencia y cuestionarios del estudio alemán, sin cambios |
| `code/01_p2n.R` | Calcula el P2N de cada persona y escribe `results/p2n.csv` |
| `code/02_wellbeing.R` | Relaciona el P2N con el bienestar; escribe `results/wellbeing.csv` y `figures/p2n_wellbeing.png` |
| `code/functions/p2n.R` | La función que calcula el P2N |
| `results/`, `figures/` | Lo que producen los guiones, incluido para poder comparar |

## Licencias

El código se publica con licencia MIT (`LICENSE`) y los datos con CC BY 4.0
(`data/LICENSE.md`, con la fuente que debe citarse).
