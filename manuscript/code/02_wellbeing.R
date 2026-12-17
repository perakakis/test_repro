# 02_wellbeing.R
# Relaciona el P2N de cada participante con su bienestar: satisfacción con la
# vida (SWL) y síntomas de depresión (DASS, subescala de depresión).
# Entrada:  results/p2n.csv (de 01_p2n.R)
#           data/german_outcomes.csv (cuestionarios; separado por ";")
# Salida:   results/wellbeing.csv (correlación y R² por medida)
#           figures/p2n_wellbeing.png
# Se ejecuta desde la raíz del repositorio: Rscript code/02_wellbeing.R

# Parámetros ####
# Medidas de bienestar y su nombre en la figura
OUTCOMES <- c(SWL   = "Satisfacción con la vida (SWL)",
              DASSd = "Depresión (DASS)")

# Lectura y unión de los datos ####
p2n <- read.csv("results/p2n.csv")
out <- read.csv("data/german_outcomes.csv", sep = ";")
d <- merge(p2n, out, by = "PID")
stopifnot(!anyDuplicated(d$PID), all(names(OUTCOMES) %in% names(d)))

# Correlación del P2N con cada medida ####
# Solo personas con P2N y con la medida respondida
res <- do.call(rbind, lapply(names(OUTCOMES), function(v) {
  ok <- !is.na(d$P2N) & !is.na(d[[v]])
  ct <- cor.test(d$P2N[ok], d[[v]][ok])
  data.frame(outcome = v, n = sum(ok),
             r  = round(unname(ct$estimate), 3),
             R2 = round(unname(ct$estimate)^2, 3),
             p  = signif(ct$p.value, 2))
}))

dir.create("results", showWarnings = FALSE)
write.csv(res, "results/wellbeing.csv", row.names = FALSE)
print(res)

# Figura ####
dir.create("figures", showWarnings = FALSE)
png("figures/p2n_wellbeing.png", width = 1800, height = 850, res = 200)
par(mfrow = c(1, 2), mar = c(4.5, 4.5, 2.5, 1))
for (v in names(OUTCOMES)) {
  ok <- !is.na(d$P2N) & !is.na(d[[v]])
  plot(d$P2N[ok], d[[v]][ok], pch = 19, col = "#1F4E79",
       xlab = "P2N", ylab = OUTCOMES[[v]],
       main = sprintf("r = %.2f, n = %d",
                      res$r[res$outcome == v], sum(ok)))
  abline(lm(d[[v]][ok] ~ d$P2N[ok]), col = "#A33B20", lwd = 2)
}
dev.off()
