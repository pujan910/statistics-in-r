# Do reviews and platforms explain video game sales? Run from this folder: Rscript analysis.R games.csv
library(ggplot2)

args <- commandArgs(trailingOnly = TRUE)
games <- read.csv(if (length(args)) args[1] else "games.csv")
games$Rating <- factor(games$Rating, levels = c("E", "E10+", "T", "M"))
games$Critic_Tier <- cut(games$Critic_Score, c(-Inf, 60, 80, 90, Inf), right = FALSE, labels = c("Poor", "Playable", "Good", "Great"))
cat(nrow(games), "games\n")

cat("\n1. Are critic tiers linked to the platform company?\n")
print(chisq.test(table(games$Critic_Tier, games$Platform_Company)))

cat("\n2. Do users rate Sony and Nintendo games differently? (Welch t-test)\n")
print(t.test(User_Score ~ Platform_Company, data = subset(games, Platform_Company %in% c("Sony", "Nintendo"))))

cat("\n3. Do user scores differ by age rating?\n")
by_rating <- aov(User_Score ~ Rating, data = games)
print(summary(by_rating))
print(kruskal.test(User_Score ~ Rating, data = games))      # check that does not assume normal data
print(TukeyHSD(by_rating))

cat("\n4. Do critics and users agree?\n")
print(cor.test(games$User_Score, games$Critic_Score))

cat("\n5. What predicts North American sales?\n")
print(summary(lm(NA_Sales ~ Critic_Score + User_Count + User_Score, data = games)))
cat("Same model on log sales, because a few huge hits dominate:\n")
print(summary(lm(log1p(NA_Sales) ~ Critic_Score + log1p(User_Count) + User_Score, data = games)))

p <- ggplot(games, aes(User_Score, Critic_Score)) + geom_point(alpha = 0.35, colour = "#2a78d6") +
  geom_smooth(method = "lm", formula = y ~ x, colour = "#d1495b", se = FALSE) +
  labs(title = "Critics and users agree, but only partly", x = "User score (0 to 10)", y = "Critic score (0 to 100)") +
  theme_minimal(base_size = 12) + theme(plot.title = element_text(face = "bold"), plot.title.position = "plot")
ggsave("scores.png", p, width = 7.5, height = 4.2, dpi = 160, bg = "white")
