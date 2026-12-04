library(tidyverse)
library(caret)
library(pROC)

set.seed(42)
n <- 1000

#Generating Synthetic Dataset
churn_data <- tibble(
  customer_id = 1:n,
  tenure_months = sample(1:72, n, replace = TRUE),
  monthly_charges = round(runif(n, 20, 120), 2),
  contract_type = sample(c("Month-to-Month", "One Year", "Two Year"), n, replace = TRUE, prob = c(0.5, 0.3, 0.2)),
  tech_support = sample(c("Yes", "No"), n, replace = TRUE, prob = c(0.4, 0.6)),
  churn = factor(sample(c("Yes", "No"), n, replace = TRUE, prob = c(0.27, 0.73)))
)

# Cleaning data and feature engineering
clean_data <- churn_data %>%
  select(-customer_id) %>%
  mutate(
    contract_type = as.factor(contract_type),
    tech_support = as.factor(tech_support),
    total_charges_est = tenure_months * monthly_charges
  )

# Stratified Data Split (80/20)
train_idx <- createDataPartition(clean_data$churn, p=0.80, list=FALSE)
train_set <- clean_data[train_idx, ]
test_set <- clean_data[-train_idx, ]

# Training Model
lr_model <- glm(churn ~ ., data = train_set, family = binomial)

# Model Eval
test_set$prob <- predict(lr_model, newdata = test_set, type="response")
test_set$pred <- factor(ifelse(test_set$prob > 0.5, "Yes", "No"), levels = levels(test_set$churn))

cm <- confusionMatrix(test_set$pred, test_set$churn, positive = "Yes")
roc_obj <- roc(test_set$churn, test_set$prob, levels = c("No", "Yes"))

  cat("Accuracy \n", cm$overall['Accuracy'], "\n")
cat("AUC Score \n", auc(roc_obj), "\n")
