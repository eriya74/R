library(ggplot2)

# Create fictional data
set.seed(123)
data <- data.frame(
  Group = rep(c("A", "B", "C"), each = 100),
  Value = c(rnorm(100, mean = 50, sd = 10),
            rnorm(100, mean = 60, sd = 15),
            rnorm(100, mean = 45, sd = 5))
)

# Create violin plot
p <- ggplot(data, aes(x = Group, y = Value, fill = Group)) +
  geom_violin(trim = FALSE) +
  geom_boxplot(width = 0.1, fill = "white") +
  theme_minimal() +
  labs(title = "Distributions of Groups A, B, and C",
       x = "Group",
       y = "Value")

# Save the plot
ggsave("violin_plot.png", plot = p, width = 8, height = 6)
print("Violin plot saved as violin_plot.png")
