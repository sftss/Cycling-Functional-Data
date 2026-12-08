setwd("C:/Users/remyg/Documents/Cycling-Functional-Data")
load("data/cycling.Rdata")
n <- nrow(cycling$WATTS)

set.seed(42)
id_train <- sort(sample(seq_len(n), size = 162)) # 75%
id_test  <- setdiff(seq_len(n), id_train) # 25%

split_df <- data.frame(
  serie = seq_len(n),
  set   = ifelse(seq_len(n) %in% id_train, "train", "test")
)

write.csv(split_df, "data/split_indices.csv", row.names = FALSE)
