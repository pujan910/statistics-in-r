# Which habits go with a higher weight? Run from this folder: Rscript analysis.R
library(ggplot2)

people <- read.csv("obesity.csv")
before <- nrow(people)
people <- unique(people)
cat(before, "rows,", before - nrow(people), "exact duplicates removed\n")

people$BMI <- people$Weight / people$Height^2
people$obese <- grepl("^Obesity", people$NObeyesdad)
cat("\nShare with obesity by family history of being overweight\n")
print(round(100 * prop.table(table(people$family_history_with_overweight, people$obese), 1), 1))
cat("\nShare with obesity by frequent high-calorie food\n")
print(round(100 * prop.table(table(people$FAVC, people$obese), 1), 1))
print(chisq.test(table(people$family_history_with_overweight, people$obese)))

numbers <- people[c("Age", "Height", "Weight", "CH2O", "FAF", "TUE")]
cat("\nCorrelations\n"); print(round(cor(numbers), 2))
cat("\nPrincipal components of age, height and weight\n")
print(summary(prcomp(people[c("Age", "Height", "Weight")], scale. = TRUE)))

share <- aggregate(obese ~ family_history_with_overweight + FAVC, people, function(v) 100 * mean(v))
share$n <- aggregate(obese ~ family_history_with_overweight + FAVC, people, length)$obese
print(share)
share$family <- ifelse(share$family_history_with_overweight == "yes", "Family history", "No family history")
share$food <- ifelse(share$FAVC == "yes", "Eats high-calorie food often", "Doesn't")
p <- ggplot(share, aes(family, obese, fill = food)) + geom_col(position = position_dodge(0.75), width = 0.68) +
  geom_text(aes(label = sprintf("%.0f%%", obese)), position = position_dodge(0.75), vjust = -0.4) +
  scale_fill_manual(values = c("#b9c4d0", "#2a78d6"), name = NULL) + scale_y_continuous(limits = c(0, 70)) +
  labs(title = "Obesity is far more common with a family history", x = NULL, y = "% with obesity") +
  theme_minimal(base_size = 12) + theme(legend.position = "top", plot.title = element_text(face = "bold"), plot.title.position = "plot")
ggsave("obesity.png", p, width = 7.5, height = 4.2, dpi = 160, bg = "white")
