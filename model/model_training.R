library(data.table)
library(pROC)

df <- fread("data/fraudDataset.csv")
df$Class <- factor(df$Class)

set.seed(123)
train_index <- sample(1:nrow(df), 0.8*nrow(df))

train <- df[train_index]
test  <- df[-train_index]

model <- glm(Class ~ Amount + Time + V14 + V17,
             data=train,
             family="binomial")

prob <- predict(model, test, type="response")
pred <- ifelse(prob > 0.5, 1, 0)

cat("Accuracy:", mean(pred == test$Class), "\n")

saveRDS(model, "model/logistic_model.rds")
save(model, file="r_scripts/model.RData")
