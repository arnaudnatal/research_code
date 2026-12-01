# Arnaud NATAL
# University of Bordeaux
# arnaud.natal@u-bordeaux.fr
# Debt trend analysis
# December 23, 2022



#--- Introduction
rm(list = ls())
setwd("C:/Users/Arnaud/Documents/MEGA/Research/Ongoing_Inequalities/Analysis")



#--- Install packages
# install.packages("tidyr", dependencies = TRUE)
# install.packages("dtwclust", dependencies = TRUE)
# install.packages("dplyr", dependencies = TRUE)



#--- Open packages
library(tidyr)
library(dtwclust)
library(dplyr)
library(ggplot2)



#--- Open datasets
income<-read.csv("income.csv")



#--- Matrices creation
index<-as.matrix(cbind(income$logincome1, income$logincome2, income$logincome3, income$logincome4))



#--- Trends analysis clustering
interactive_clustering(index)




#--- Manually trends analysis
cl<-tsclust(index,
  type = "hierarchical",
  distance = "L2",
  k = 5L,
  seed = 0L,
  preproc = NULL,
  control = hierarchical_control(method = "ward.D")
  )

plot(cl, type = "dendrogram")
plot(cl, type = "series")
plot(cl, type = "centroids")






#--- Datasets extraction
res<-clust@cluster


#--- Step2
data<-cbind(income, res)

write.csv(data,"indextrend.csv")
