#--------------------------------------------------------------------------------------

#Write a R program to create a Data frames which 
#contain details of 5 employees and display the details.

# Create a data frame with details of 5 employees
employees <- data.frame(
  Emp_ID = c(101, 102, 103, 104, 105),
  Name = c("Aarav", "Priya", "Rohan", "Meera", "Kabir"),
  Age = c(28, 32, 25, 30, 35),
  Department = c("IT", "HR", "Finance", "Marketing", "Operations"),
  Salary = c(55000, 62000, 48000, 58000, 70000)
)

# Display the employee details
print(employees)

#--------------------------------------------------------------------------------------

#Write a R program to create a list of heterogeneous data, 
#which include character, numeric and logical vectors. Print the lists.

# Create a list containing character, numeric, and logical vectors
my_list <- list(
  Character_Vector = c("Apple", "Banana", "Cherry"),
  Numeric_Vector = c(10, 20.5, 30, 40.2),
  Logical_Vector = c(TRUE, FALSE, TRUE, TRUE)
)

# Print the list
print(my_list)

#--------------------------------------------------------------------------------------

#Write a R program to create bell curve of a random normal distribution.

# Set seed for reproducibility
set.seed(123)

# Generate 1000 random numbers from a normal distribution (mean = 0, sd = 1)
data <- rnorm(1000, mean = 0, sd = 1)

# Plot histogram with probability density
hist(
  data,
  probability = TRUE,
  col = "lightblue",
  border = "white",
  main = "Bell Curve of a Random Normal Distribution",
  xlab = "Values",
  ylab = "Density"
)

# Overlay the smooth bell curve
lines(density(data), col = "darkblue", lwd = 2)

#--------------------------------------------------------------------------------------

#Write a R program to create a simple bar plot of five subjects marks.

# Define marks and subject names
marks <- c(85, 78, 92, 74, 88)
subjects <- c("Math", "Science", "English", "History", "Computer")

# Create the bar plot
barplot(
  marks, 
  names.arg = subjects,
  main = "Marks in Five Subjects",
  xlab = "Subjects",
  ylab = "Marks",
  col = "steelblue",
  ylim = c(0, 100)
)

#--------------------------------------------------------------------------------------

#Write a R program to create a 5 × 4 matrix , 
#3 × 3 matrix with labels and fill the matrix by rows 
#and 2 × 2 matrix with labels and fill the matrix by columns.

# 1. 5 x 4 Matrix
m1 <- matrix(1:20, nrow = 5, ncol = 4)
cat("5 x 4 Matrix:\n")
print(m1)

# 2. 3 x 3 Matrix with labels, filled by rows
row_names_3 <- c("R1", "R2", "R3")
col_names_3 <- c("C1", "C2", "C3")
m2 <- matrix(
  1:9,
  nrow = 3,
  ncol = 3,
  byrow = TRUE,
  dimnames = list(row_names_3, col_names_3)
)
cat("\n3 x 3 Matrix (filled by rows):\n")
print(m2)

# 3. 2 x 2 Matrix with labels, filled by columns
row_names_2 <- c("Row1", "Row2")
col_names_2 <- c("Col1", "Col2")
m3 <- matrix(
  c(10, 20, 30, 40),
  nrow = 2,
  ncol = 2,
  byrow = FALSE,
  dimnames = list(row_names_2, col_names_2)
)
cat("\n2 x 2 Matrix (filled by columns):\n")
print(m3)

#--------------------------------------------------------------------------------------

#Write a R program to create a sequence of numbers from 20 to 50 
#and find the mean of numbers from 20 to 60 and sum of numbers from 51 to 91.

# Sequence of numbers from 20 to 50
seq_20_50 <- seq(20, 50)
cat("Sequence from 20 to 50:\n")
print(seq_20_50)

# Mean of numbers from 20 to 60
mean_20_60 <- mean(20:60)
cat("\nMean of numbers from 20 to 60:", mean_20_60, "\n") # Output: 40

# Sum of numbers from 51 to 91
sum_51_91 <- sum(51:91)
cat("Sum of numbers from 51 to 91:", sum_51_91, "\n")    # Output: 2911

#--------------------------------------------------------------------------------------

#plotting

barplot(airquality$Ozone, main="Ozone Concentration in air", xlab="Ozone levels", horiz=TRUE)
barplot(airquality$Ozone, main="Ozone Concentration in air", ylab="Ozone levels", col="blue", horiz=FALSE)
hist(airquality$Temp, main="Maximum Daily Temperature", xlab="Temperature(Fahrenheit)", xlim=c(50,125), col="orange", freq=TRUE)
boxplot(airquality$Wind, main="Average wind speed", xlab="Miles per hour", ylab="Wind", col="orange", border="brown", horizontal=TRUE, notch=TRUE)
boxplot(airquality[,1:4], main="Box Plots for Air Quality Parameters")
plot(airquality$Ozone, airquality$Month, main="Scatterplot Example", xlab="Ozone concentration (ppb)", ylab="Month of observation", pch=19)
data = matrix(sample(1:100, 25), nrow=5, ncol=5)
colnames(data) = paste0("col", 1:5)
rownames(data) = paste0("row", 1:5)
heatmap(data)

#--------------------------------------------------------------------------------------

#R Basics
print("Hello World")
a = 10
b <- 20
30 -> c
x = c(2, 3, 7)
y = c(5, 8, 9)
print(x + y)
print(x - y)
print(x * y)
print(x / y)
print(x %% y)
print(x ^ y)
print(x[1])
print(x > y)
print(c(TRUE, FALSE) & c(TRUE, TRUE))
print(c(TRUE, FALSE) | c(TRUE, TRUE))
print(!TRUE)

a <- as.integer(readline("Enter a number: "))
if (a %% 2 == 0) {
  print("Even")
} else {
  print("Odd")
}

a <- as.integer(readline("a: "))
b <- as.integer(readline("b: "))
c <- as.integer(readline("c: "))
if (a >= b && a >= c) {
  print(a)
} else if (b >= a && b >= c) {
  print(b)
} else {
  print(c)
}

a <- as.integer(readline("Number: "))
count <- 0
if (a > 1) {
  for (i in 1:a) {
    if (a %% i == 0) {
      count <- count + 1
    }
  }
}
if (count == 2) {
  print("Prime")
} else {
  print("Not Prime")
}

a <- as.integer(readline("Number: "))
fact <- 1
if (a < 0) {
  print("Not defined")
} else {
  if (a > 0) {
    for (i in 1:a) {
      fact <- fact * i
    }
  }
  cat("Factorial:", fact, "\n")
}

n <- as.integer(readline("Terms: "))
a <- 0
b <- 1
for (i in seq_len(n)) {
  cat(a, " ")
  c <- a + b
  a <- b
  b <- c
}
cat("\n")

year <- as.integer(readline("Year: "))
if (year %% 400 == 0 || (year %% 4 == 0 && year %% 100 != 0)) {
  print("Leap Year")
} else {
  print("Not a Leap Year")
}

#--------------------------------------------------------------------------------------

#Create Two Data Frames and Merge Them
df1 <- data.frame(
  roll_no = c(101, 102, 103),
  name = c("Soham", "Bruce", "Selina"),
  class = c("TY-CS", "TY-CS", "TY-IT")
)

df2 <- data.frame(
  roll_no = c(101, 102, 103),
  subject = c("BDA", "AI", "ML"),
  marks = c(92, 85, 89)
)

merged_df <- merge(df1, df2, by = "roll_no")
print(merged_df)
