# p2n.R: ratio de cambios de afecto positivo a negativo (P2N)
#
# p2n(valence, center = 50)
#   valence: serie de valencia de una persona, en el orden en que se registró
#            (escala 0-100; puede contener NA)
#   center:  valor neutro de la escala; por encima es afecto positivo y por
#            debajo, negativo
#   Devuelve el número de cambios de positivo a negativo dividido por el número
#   de registros positivos, o NA si la persona no tiene ningún cambio.
#
# Es el mismo método que la función ASR() del artículo (repositorio
# valence-article, code/ASR.r), escrito en R base:
#   - un registro igual al valor neutro no es ni positivo ni negativo;
#   - los NA se mantienen en la serie, de modo que solo se cuenta un cambio
#     entre dos registros consecutivos sin hueco entre ellos.

p2n <- function(valence, center = 50) {
  s <- sign(valence - center)            # +1 positivo, -1 negativo, 0 neutro
  if (sum(!is.na(s)) < 2) return(NA_real_)
  n_pos <- sum(s > 0, na.rm = TRUE)
  n_p2n <- sum(diff(s) == -2, na.rm = TRUE)  # de +1 a -1 en el registro siguiente
  if (n_p2n == 0) return(NA_real_)
  n_p2n / n_pos
}
