# Rscript cours/12/assets/lambert1960-jugements.R [chemin-de-sortie.png]
# Lambert et al. (1960), tableau 1, colonnes Over-all et texte des résultats.
# -1 : différence significative en faveur du français ; 0 : non significative ;
#  1 : différence significative en faveur de l’anglais. Aucune taille d’effet.

traits <- c("Intelligence", "Ambition", "Leadership", "Sociabilit\u00e9", "Gentillesse")
directions <- list(
  "Groupe francophone" = c(1, 1, 1, 1, -1),
  "Groupe anglophone" = c(1, 1, 0, 0, 1)
)
labels <- c("Fran\u00e7ais", "\u00c9cart non\nconcluant", "Anglais")
palette <- c("#006f64", "#61717b", "#2b55a2")
fond <- c("#e7f4f0", "#f0f3f5", "#e9effb")

arguments <- commandArgs(trailingOnly = TRUE)
sortie <- if (length(arguments)) arguments[1] else "cours/12/assets/lambert1960-jugements.png"

png(sortie, width = 1800, height = 640, res = 180, bg = "white", type = "cairo")
par(mar = c(0, 0, 0, 0), family = "sans", xaxs = "i", yaxs = "i")
plot.new()
plot.window(xlim = c(0, 10), ylim = c(0, 3.56))

hauteurs <- seq(2.48, 0.76, length.out = length(traits))
text(1.73, hauteurs, traits, adj = 1, col = "#243746", cex = 1.14)

centres <- c(3.86, 7.92)
for (i in seq_along(directions)) {
  colonnes <- centres[i] + c(-1.18, 0, 1.18)
  text(centres[i], 3.29, names(directions)[i], cex = 1.34, col = "#183650", font = 2)
  text(centres[i], 2.93, "Version mieux \u00e9valu\u00e9e", cex = 0.94, col = "#445866")
  rect(colonnes - 0.53, 0.55, colonnes + 0.53, 2.71, col = fond, border = NA)
  abline(h = head(hauteurs, -1) - diff(rev(hauteurs))[1] / 2, col = "#ffffff", lwd = 1)
  positions <- directions[[i]] + 2L
  points(colonnes[positions], hauteurs, pch = 19, cex = 1.48, col = palette[positions])
  text(colonnes, 0.27, labels, cex = 0.92, col = palette, font = 2)
}

invisible(dev.off())
