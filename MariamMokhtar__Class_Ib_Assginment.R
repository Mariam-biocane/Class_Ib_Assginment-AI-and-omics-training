dir.create("data")
dir.create("patient_id")
dir.create("gender")
dir.create("age")
dir.create("bmi")
dir.create("smoker")
dir.create("diagnosis")

data <- read.csv(file.choose())

# check the classification
class(data$patient_id)
class(data$age)
class(data$gender)
class(data$smoker)
class(data$diagnosis)
class(data$bmi)


# data visualisation
plot(data$age_binary)
hist(data$age)
barplot(data$age)
plot(data$bmi_)
hist(data$bmi)
barplot(data$bmi)

# check data stats

summary(data$age)
summary(data$bmi)
summary(data$gender)
summary(data$smoking)
summary(data$diagnosis)

#convert factor into numeric factor
data$gender_binary <- as.factor(data$gender)
class(data$gender_binary)
data$diagnosis_binary <- as.factor(data$diagnosis)
class(data$diagnosis_binary)
data$bmi_smoker <- as.factor(data$smoker_binary)
> class(data$smoker_binary)

# clear data
data <- data[, -2:-6]
data <- data[, -5]


save.image(file = "MariamMokhtar_Class_Ib_Assginment.RData")
