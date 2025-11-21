library(data.table)

df <- fread("data/fraudDataset.csv")
load("r_scripts/model.RData")

set.seed(123)
index <- sample(1:nrow(df), 0.8 * nrow(df))
train <- df[index]
test  <- df[-index]

prob <- predict(model, newdata=test, type="response")
pred <- ifelse(prob > 0.5, 1, 0)

actual <- test$Class
cm <- table(actual, pred)

TN <- cm[1,1]
FP <- cm[1,2]
FN <- cm[2,1]
TP <- cm[2,2]

accuracy  <- (TP + TN) / sum(cm)
precision <- ifelse(TP + FP == 0, 0, TP / (TP + FP))
recall    <- ifelse(TP + FN == 0, 0, TP / (TP + FN))
f1        <- ifelse(precision + recall == 0, 0, 2 * precision * recall / (precision + recall))

# Confusion matrix plot
png("static/confusion_matrix.png", width=500, height=400)
fourfoldplot(cm,
             color = c("#00a651", "#ff0000"),
             main="Confusion Matrix")
invisible(dev.off())   # <- FIX
                      # no more "null device"

# Output metrics cleanly
cat(sprintf("%.4f,%.4f,%.4f,%.4f", accuracy, precision, recall, f1))
