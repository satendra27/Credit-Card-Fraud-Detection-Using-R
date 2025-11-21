library(data.table)

# Load dataset
df <- fread("data/fraudDataset.csv")

# -------- Fraud vs Normal --------
png("static/fraud_bar.png", width=800, height=600)
counts <- table(df$Class)
barplot(counts, 
        col=c("green", "red"),
        main="Fraud vs Normal Count",
        xlab="Class (0 = Normal, 1 = Fraud)",
        ylab="Count")
dev.off()

# -------- Amount Distribution --------
png("static/amount_dist.png", width=800, height=600)
hist(df$Amount[df$Class==0], col=rgb(0,1,0,0.5),
     main="Amount Distribution", xlab="Amount", breaks=50)
hist(df$Amount[df$Class==1], col=rgb(1,0,0,0.5), add=TRUE, breaks=50)
legend("topright", legend=c("Normal","Fraud"),
       fill=c(rgb(0,1,0,0.5), rgb(1,0,0,0.5)))
dev.off()

# -------- V14 Distribution --------
png("static/v14_dist.png", width=800, height=600)
hist(df$V14, col="steelblue", breaks=50,
     main="Risk Score 1 (V14) Distribution", xlab="V14")
dev.off()

# -------- V17 Distribution --------
png("static/v17_dist.png", width=800, height=600)
hist(df$V17, col="orange", breaks=50,
     main="Risk Score 2 (V17) Distribution", xlab="V17")
dev.off()
