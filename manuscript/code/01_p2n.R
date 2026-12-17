# 01_p2n.R
# Calcula, para cada participante del estudio alemán, el ratio de cambios
# de afecto positivo a negativo (P2N) a partir de su serie de valencia.
# Entrada:  data/german_valence.csv (un registro por fila: PID, UNIT = día,
#           BEEP = registro del día, Happy = valencia de 0 a 100)
# Salida:   results/p2n.csv (una fila por participante)
# Se ejecuta desde la raíz del repositorio: Rscript code/01_p2n.R

# Parámetros ####
# Proporción mínima de registros respondidos para incluir a una persona,
# la misma que en el artículo
MIN_COMPLIANCE <- 0.75
# Valor neutro de la escala de valencia
CENTER <- 50

source("code/functions/p2n.R")

# Comprobación del método con casos de resultado conocido ####
# Positivo, negativo, positivo, negativo: dos cambios a negativo y dos
# registros positivos, P2N = 1
stopifnot(p2n(c(60, 40, 60, 40)) == 1)
# Sin ningún cambio a negativo, P2N no está definido
stopifnot(is.na(p2n(c(60, 70, 80))))
# Un hueco (NA) interrumpe la serie: no se cuenta el cambio de 60 a 40
stopifnot(is.na(p2n(c(60, NA, 40, 45))))

# Lectura de los datos ####
d <- read.csv("data/german_valence.csv", na.strings = "NA")
d <- d[order(d$PID, d$UNIT, d$BEEP), ]

# Cumplimiento ####
# Proporción de registros con valencia respondida, por persona
compliance <- tapply(!is.na(d$Happy), d$PID, mean)
keep <- names(compliance)[compliance > MIN_COMPLIANCE]

# P2N por participante ####
res <- data.frame(
  PID        = keep,
  compliance = round(as.numeric(compliance[keep]), 3),
  n_obs      = sapply(keep, function(id) sum(!is.na(d$Happy[d$PID == id]))),
  P2N        = sapply(keep, function(id) p2n(d$Happy[d$PID == id], CENTER))
)
stopifnot(nrow(res) == length(keep), !anyDuplicated(res$PID))

dir.create("results", showWarnings = FALSE)
write.csv(res, "results/p2n.csv", row.names = FALSE)
cat(sprintf("Participantes incluidos: %d de %d.\n",
            length(keep), length(compliance)))
