grades <- data.frame(
  Name = c("Chris", "Mary", "Henry", "Anna"),
  Sex = c("m", "f", "m", "f"),
  Analysis = c(3.5, 4.5, 5.0, 4.5),
  Algebra = c(4.0, 5.0, 4.0, 3.5)
)
grades
#b)
head(grades, 2)
#c)
str(grades)
#d)
mean(grades$Analysis)
#e)
grades$Mean <- rowMeans(grades[, c("Analysis", "Algebra")], na.rm = TRUE)
grades
#f)
grades_female <- subset(grades, Sex == "f")
grades_female
#g)
grades_high <- subset(grades, Analysis >= 4.5 | Algebra >= 4.5)
grades_high
#h)
sum(grades$Analysis >= 4.5)