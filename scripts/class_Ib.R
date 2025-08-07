# To check current working directory
getwd()

# To change current directory to 'AI_Omics_Internship_2025' folder
setwd("C:\\Users\\HELLO\\Desktop\\AI_Omics_Internship_2025")

# Created project folder - Module_I

# Organise project folder
# Create subfolders
dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")

#Load the dataset into R environment
patient_info = read.csv(file.choose())

# Inspect the structure of the dataset using appropriate R functions
str(patient_info)


# Identify variables with incorrect or inconsistent data types
  # diagnosis and gender should be factor data type

  # convert the datatype for diagnosis to factor
  patient_info$diagnosis_fac <- as.factor(patient_info$diagnosis)
  str(patient_info)
  
    # clean the dataset to contain only the right columns and its datatypes
    names(patient_info)
    patient_info[,4]
    #removes the diagnosis column whose datatype is character
    patient_info <- patient_info[,-4]
    names(patient_info)
  
  #convert the datatype for gender to factor
  patient_info$gender_fac <- as.factor(patient_info$gender)
  str(patient_info)
  
    # clean the dataset to contain only the right columns and its datatypes
    names(patient_info)
    patient_info[,3]
    #removes the gender column whose datatype is character
    patient_info <- patient_info[,-3]
    names(patient_info)
  
# Create a new variable for smoking status as a binary factor
  # convert the datatype for smoker to factor
  patient_info$smoker_fac <- as.factor(patient_info$smoker)
  str(patient_info)
  #convert factor into numeric factor
  patient_info$smoker_status <- ifelse(patient_info$smoker_fac == "Yes", 1, 0)
  str(patient_info)
    #convert back to factor datatype
  patient_info$smoker_status <- as.factor(patient_info$smoker_status)
  str(patient_info)
 
    # clean the dataset to contain only the right columns and its datatypes
    names(patient_info)
    patient_info[,4]
    #removes the smoker column whose datatype is character
    patient_info <- patient_info[,-4]
    names(patient_info)
    
    
# Save the cleaned dataset to csv
  write.csv(patient_info, file = "clean_data\\patient_info_clean.csv")
