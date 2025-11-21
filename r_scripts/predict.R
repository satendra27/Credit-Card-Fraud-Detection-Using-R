library(data.table)

args <- commandArgs(trailingOnly = TRUE)

# values from Flask form
Amount <- as.numeric(args[1])
Time   <- as.numeric(args[2])
V14    <- as.numeric(args[3])
V17    <- as.numeric(args[4])

model <- readRDS("model/logistic_model.rds")

newdata <- data.table(
  Amount = Amount,
  Time   = Time,
  V14    = V14,
  V17    = V17
)

prob <- predict(model, newdata, type="response")

cat(prob)
