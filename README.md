# Statistics in R

📅 **Fall 2023 – Spring 2024** (class projects) · scripts rewritten in **December 2026**

Three short studies that use statistics to answer a plain question. Each folder has one script that prints the tests and draws the chart.

## 1. What makes a cereal's rating go up or down?

*Spring 2024*

![Effect of each nutrient](cereal-ratings/effects.png)

Fiber raises the rating most, and sugar lowers it most. Nine nutrition facts explain **99.4%** of the differences between 74 cereals.

**That fit is too good to be opinion.** Add calories and the model predicts the ratings perfectly, so the rating is almost certainly calculated from the nutrition label. One caution: fiber and potassium rise together, so their separate effects are less certain.

*Methods: multiple regression, backward selection (BIC), VIF, Shapiro-Wilk.* · [script](cereal-ratings/analysis.R)

## 2. Do reviews explain video game sales?

*Fall 2023*

![Critic and user scores](video-games/scores.png)

In a sample of 600 games:

- **Critics and users partly agree** (correlation 0.57).
- **Better critic scores go with higher North American sales**, but the model explains only 28% of the differences. The number of user ratings is the strongest predictor, and that may be a result of sales, not a cause.
- **The platform company doesn't matter much.** I found no clear link with critic ratings (p = 0.17), and no difference between Sony and Nintendo in user scores (p = 0.79).

*Methods: chi-squared, t-test, ANOVA, Kruskal-Wallis, Tukey, regression.* · [script](video-games/analysis.R)

## 3. Which habits go with obesity?

*Spring 2024*

![Obesity by family history and diet](obesity/obesity.png)

Obesity is far more common among people with a family history of being overweight (56% vs. 2%). Among them, it is also far more common in those who often eat high-calorie food (60% vs. 12%).

**Read this one with care.** The dataset's authors generated about 77% of the records with software, so the pattern shows how the data was built as much as how people live.

*Methods: chi-squared, correlation, principal component analysis.* · [script](obesity/analysis.R)

## Run it

```bash
Rscript -e 'install.packages("ggplot2")'
cd cereal-ratings && Rscript analysis.R
cd ../obesity && Rscript analysis.R
cd ../video-games && Rscript analysis.R games.csv
```

## Data

| Study | Source |
|---|---|
| Cereals | The public 77-cereal nutrition dataset. Three cereals with missing values are left out |
| Video games | Not included. The columns match the "Video Game Sales with Ratings" dataset on Kaggle |
| Obesity | [UCI Machine Learning Repository](https://doi.org/10.24432/C5H31Z), Palechor and De la Hoz Manotas (2019), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |

*These started as statistics class projects at the University of Illinois Chicago. The obesity study was a team project (3 people). I later rewrote the scripts and fixed mistakes in the originals.*
