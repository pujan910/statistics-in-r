# What makes a cereal's rating go up or down? Run from this folder: Rscript analysis.R
library(ggplot2)

cereals <- read.csv("cereals.csv")
cereals[cereals == -1] <- NA                       # -1 means "not reported"
cereals <- cereals[complete.cases(cereals), ]
cat(nrow(cereals), "cereals with complete data\n")

nutrients <- c("protein", "fat", "sodium", "fiber", "carbo", "sugars", "potass", "vitamins", "weight", "cups")
full <- lm(reformulate(nutrients, "rating"), data = cereals)
final <- step(full, direction = "backward", k = log(nrow(cereals)), trace = 0)   # BIC
print(summary(final))
cat("Variance inflation factors\n")
x <- model.matrix(final)[, -1]
print(round(diag(solve(cor(x))), 2))
print(shapiro.test(resid(final)))

# With calories added, the fit is perfect: the rating is a formula, not an opinion.
with_calories <- lm(reformulate(c(nutrients, "calories"), "rating"), data = cereals)
cat("R-squared with calories:", format(suppressWarnings(summary(with_calories))$r.squared, digits = 8), "\n")

# Effect of a typical (one standard deviation) increase, so nutrients in different units can be compared.
effect <- coef(final)[-1] * sapply(cereals[names(coef(final))[-1]], sd)
chart <- data.frame(nutrient = c(protein = "Protein", fat = "Fat", sodium = "Sodium", fiber = "Fiber", carbo = "Carbs",
  sugars = "Sugar", potass = "Potassium", vitamins = "Vitamins", weight = "Serving weight", cups = "Cups")[names(effect)],
  effect = effect)
p <- ggplot(chart, aes(effect, reorder(nutrient, effect), fill = effect > 0)) +
  geom_col(width = 0.7, show.legend = FALSE) + geom_vline(xintercept = 0, colour = "grey30") +
  scale_fill_manual(values = c("#d1495b", "#2a78d6")) +
  labs(title = "Fiber raises a cereal's rating most, sugar lowers it most", x = "Change in rating points for a typical increase", y = NULL) +
  theme_minimal(base_size = 12) + theme(panel.grid.major.y = element_blank(), plot.title = element_text(face = "bold"), plot.title.position = "plot")
ggsave("effects.png", p, width = 7.5, height = 4, dpi = 160, bg = "white")
