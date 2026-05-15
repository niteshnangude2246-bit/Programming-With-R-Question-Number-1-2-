# Create dataset
student_df <- data.frame(
  name = c(" Raj","Amit ","Neha"," raj","Amit "),
  marks = c("80","90",NA,"85","90"),
  city = c("Pune"," pune","Mumbai","PUNE","Mumbai")
)

# 1. Remove extra spaces
student_df$name <- trimws(student_df$name)

# 2. Convert names to lowercase
student_df$name <- tolower(student_df$name)

# 3. Convert marks to numeric
student_df$marks <- as.numeric(student_df$marks)

# Handle missing values
student_df$marks[is.na(student_df$marks)] <- mean(student_df$marks, na.rm = TRUE)

# 4. Standardize city names
student_df$city <- tolower(trimws(student_df$city))

# 5. Filter students with marks > 80
filtered_df <- student_df[student_df$marks > 80, ]

# 6. Create grade column
student_df$grade <- ifelse(student_df$marks >= 85, "A", "B")

# Display final dataset
print(student_df)

# Display filtered data
print(filtered_df)

