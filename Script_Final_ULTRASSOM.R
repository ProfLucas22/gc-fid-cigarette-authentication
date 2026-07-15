library("GCalignR") 

#Só para você poder se orientar com relação os códigos

#PGY = Marcas paraguaias contrabandeadas
#ILEG = Marcas de cigarros nacionais que perderam registro sanitário da ANVISA
#NAC= Marcas de cigarros nacionais presentes somente em comunidades e centros específicos, com circulação nacional restrita
#BRA = Marcas de cigarros pertencentes a empresas de tabaco multinacinais (como p.ex o cigarro Marlboro), com cirulação nacional irrestrita
#FALS = Marcas de cigarros que são falsificações de marcas contrabandeadas do Paraguai. 

library("GCalignR") 

dados<-read_peak_list('ULTRASSOM_FINAL.txt', sep = "\t", rt_col_name='RT', check = T)

check_input(data = dados,plot = T)

peak_interspace(data = dados, rt_col_name = "RT",
                quantile_range = c(0, 0.8), quantiles = 0.05)


peak_data_aligned <- align_chromatograms(data = dados, # input data
                                         rt_col_name = "RT", # retention time variable name 
                                         rt_cutoff_low = 10, # remove peaks below 15 Minutes
                                         #rt_cutoff_high = 45, # remove peaks exceeding 45 Minutes
                                         #reference = "Branco", # choose automatically 
                                         max_linear_shift = 0.12, # max. shift for linear corrections
                                         max_diff_peak2mean = 0.05, # max. distance of a peak to the mean across samples
                                         min_diff_peak2peak = 0.05, # min. expected distance between peaks 
                                         blanks = "BRANCO", # negative control
                                         delete_single_peak = FALSE, # delete peaks that are present in just one sample 
                                         write_output = NULL) # add variable names to write aligned data to text files






peak_data_aligned <- align_chromatograms(data = dados,
                                         rt_col_name = "RT", 
                                         rt_cutoff_low = 10,
                                         #reference = "Branco", 
                                         max_linear_shift = 0.12, 
                                         max_diff_peak2mean = 0.05, 
                                         min_diff_peak2peak = 0.1,  
                                         blanks = "BRANCO", 
                                         delete_single_peak = TRUE,  
                                         write_output = NULL) 



print(peak_data_aligned)

plot(peak_data_aligned)

gc_heatmap(peak_data_aligned)

scent<- norm_peaks(peak_data_aligned , conc_col_name = "Area",rt_col_name = "RT",out = "data.frame") 


scent <- log(scent + 1) 


plot(hclust(dist(scale(scent)), method = "ward.D2"))

################################### Montagem LDA #####################################

library(MASS)
library(lares)

grupos<-left(rownames(scent), 2)



scent$grupos<-c("Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai",
"Paraguai","Paraguai","Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
"Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
"Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
"Multinacional","Multinacional","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai",
"Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Multinacional","Multinacional","Multinacional","Multinacional",
"Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
"Paraguai","Paraguai","Paraguai","Falsificada","Falsificada","Falsificada",
"Sem_Registro_Sanitário","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
"Sem_Registro_Sanitário","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
"Regional","Regional","Regional","Regional","Regional","Regional",
"Regional","Regional","Regional","Regional","Regional","Regional",
"Regional","Regional","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
"Sem_Registro_Sanitário","Regional","Regional","Regional",
"Regional","Regional","Falsificada","Falsificada","Falsificada",
"Falsificada","Falsificada","Falsificada","Regional","Regional","Regional")

grupos2<-c("Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai",
           "Paraguai","Paraguai","Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
           "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
           "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
           "Multinacional","Multinacional","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai",
           "Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Multinacional","Multinacional","Multinacional","Multinacional",
           "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
           "Paraguai","Paraguai","Paraguai","Falsificada","Falsificada","Falsificada",
           "Sem_Registro_Sanitário","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
           "Sem_Registro_Sanitário","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
           "Regional","Regional","Regional","Regional","Regional","Regional",
           "Regional","Regional","Regional","Regional","Regional","Regional",
           "Regional","Regional","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
           "Sem_Registro_Sanitário","Regional","Regional","Regional",
           "Regional","Regional","Falsificada","Falsificada","Falsificada",
           "Falsificada","Falsificada","Falsificada","Regional","Regional","Regional")


LLL<-lda(scent[,1:189], scent$grupos)

attributes(LLL)

lda_prediction <- predict(LLL)

scalas<-as.data.frame(lda_prediction$x)

cml<-table(scentnovo$grupos, lda_prediction$class)
cml

theme_set(theme_bw(base_size = 14))
ggplot(scalas, aes(x=LD1,y=LD2, colour=as.factor(grupos2)))+
  geom_point()+
  geom_text_repel(aes(label=grupos2))+
  scale_colour_manual("Procedência", values=c("navy", 'firebrick3', "orange", "red", "green"))+
  xlab("LD1 (62,88)")+
  ylab('LD2 (20,96%)')+
  theme(legend.position = c(0.9, 0.1), legend.margin = margin(5,5,5,5),
        legend.background = element_rect(fill='gray90', colour='black'))
library(ggrepel)
library(ggplot2)
ggplot(scalas, aes(x=LD1,y=LD2, colour=as.factor(grupos)))+
  geom_point()+
  geom_text_repel(aes(label=grupos2))

ggplot(scalas, aes(x=LD1,y=LD2, colour=as.factor(grupos2)))+
  geom_point()+
  geom_text_repel(aes(label=grupos))


######################### TESTE DE MULTICOLINEARIDADE####################

library(corrplot)

correl<-cor(scent[,1:189])

correl2<-sapply(as.data.frame(correl), as.numeric)

correl2<-as.data.frame(abs(correl2))

str(correl2)

for (i in 1:189){
  for (j in 1:189){
    correl[i,j]<-ifelse(correl[i,j]>0.55, 1, 0)
  }
}


for (i in 1:189) {rename(scent, i = amor)
  }


barplot(apply(correl, 2, sum))

apply(correl, 2, sum)

listagem<-data.frame(which(apply(correl, 2, sum)>=2))
lista<-rownames(listagem)


library(dplyr)
scentnovo<-scent[,!(names(scent) %in% lista)]
scentnovo$grupos<-c("Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai",
                "Paraguai","Paraguai","Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
                "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
                "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
                "Multinacional","Multinacional","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai",
                "Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Multinacional","Multinacional","Multinacional","Multinacional",
                "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
                "Paraguai","Paraguai","Paraguai","Falsificada","Falsificada","Falsificada",
                "Sem_Registro_Sanitário","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
                "Sem_Registro_Sanitário","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
                "Regional","Regional","Regional","Regional","Regional","Regional",
                "Regional","Regional","Regional","Regional","Regional","Regional",
                "Regional","Regional","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
                "Sem_Registro_Sanitário","Regional","Regional","Regional",
                "Regional","Regional","Falsificada","Falsificada","Falsificada",
                "Falsificada","Falsificada","Falsificada","Regional","Regional","Regional")

grupos2<-c("Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai",
           "Paraguai","Paraguai","Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
           "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
           "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
           "Multinacional","Multinacional","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai",
           "Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Paraguai","Multinacional","Multinacional","Multinacional","Multinacional",
           "Multinacional","Multinacional","Multinacional","Multinacional","Multinacional",
           "Paraguai","Paraguai","Paraguai","Falsificada","Falsificada","Falsificada",
           "Sem_Registro_Sanitário","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
           "Sem_Registro_Sanitário","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
           "Regional","Regional","Regional","Regional","Regional","Regional",
           "Regional","Regional","Regional","Regional","Regional","Regional",
           "Regional","Regional","Sem_Registro_Sanitário","Sem_Registro_Sanitário",
           "Sem_Registro_Sanitário","Regional","Regional","Regional",
           "Regional","Regional","Falsificada","Falsificada","Falsificada",
           "Falsificada","Falsificada","Falsificada","Regional","Regional","Regional")


LLL<-lda(scentnovo [,1:86], scentnovo$grupos)

attributes(LLL)

lda_prediction <- predict(LLL)

scalas<-as.data.frame(lda_prediction$x)

ggplot(scalas, aes(x=LD1,y=LD2, colour=as.factor(grupos)))+
  geom_point()+
  geom_text_repel(aes(label=grupos2))

ggplot(scalas, aes(x=LD1,y=LD2, colour=as.factor(grupos2)))+
  geom_point()+
  geom_text_repel(aes(label=grupos))

theme_set(theme_bw(base_size = 14))
ggplot(scalas, aes(x=LD1,y=LD2, colour=as.factor(grupos2)))+
  geom_point()+
  geom_text_repel(aes(label=grupos))+
  scale_colour_manual("Procedência", values=c("navy", 'firebrick3', "red", "black", "green"))+
  xlab("LD1 (61%)")+
  ylab('LD2 (17,81%)')+
  theme(legend.position = c(0.5, 0.1), legend.margin = margin(2,2,2,2),
        legend.background = element_rect(fill='gray90', colour='black'))


theme_set(theme_bw(base_size = 14))
ggplot(scalas, aes(x=LD1,y=LD2, colour=as.factor(grupos2)))+
  geom_point()+
  geom_text_repel(aes(label=grupos2))+
  scale_colour_manual("Procedência", values=c("navy", 'firebrick3', "orange", "red", "green"))+
  xlab("LD1 (55.1%)")+
  ylab('LD2 (35.19%)')+
  theme(legend.position = c(3, 2), legend.margin = margin(2,2,2,2),
        legend.background = element_rect(fill='gray90', colour='black'))
############################ DIFERENCIANDO AS AMOSTRAS DE GRUPOS NÃO CONDIZENTES####################








library(caret)
df3<-train(scent$grupos~data=scent, method="lda", trControl=trainControl(method="LOOCV"))


df3<-train(scent$grupos~.,data=scent, method="lda", trControl=trainControl(method="LOOCV"))


df2<-lda(scent[,1:186],scent$grupos)


C<- predict(df2)
confusionMatrix(grupos2, df2$class)



#################################################################################################################################################################################################

ind <- sample(2, nrow(scentnovo),
              replace = TRUE,
              prob = c(0.6, 0.4))


training <- scentnovo[ind==1,]
testing <- scentnovo[ind==2,]


grupos<-left(rownames(training), 2)

gruposdeteste<-left(rownames(testing), 2)




testing$grupos <- c("Paraguai","Paraguai","Paraguai", "Paraguai", "Paraguai", 
                 "Multinacional", "Multinacional", "Multinacional", "Multinacional", "Multinacional", "Multinacional",
                    "Multinacional", "Multinacional", "Multinacional",
                  "Paraguai","Paraguai","Paraguai",
                  "Multinacional", "Multinacional", "Multinacional",
                  "Paraguai",
                  "Falsificada",
                  "Sem_Registro_Sanitario", "Sem_Registro_Sanitario", 
                  "Sem_Registro_Sanitario",
                  "Regional", "Regional",
                  "Regional", "Regional",
                  "Sem_Registro_Sanitario",
                  "Regional", "Regional",
                  "Falsificada", "Falsificada", "Falsificada",
                  "Regional")
                  
                  
u<-lda(testing[,1:85], testing$grupos)                  
                  
                  
testing<-testing[-c(77)]



lda_testing <- predict(u)

cml <- table(testing$grupos, lda_testing$class)

mean(testing$grupos==lda_testing$class)

######################################################################################################################################################################################################
TESTE roc

library(pROC)

multiclass.roc(testing$grupos,lda_testing$posterior[,1],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)



multiclass.roc(testing$grupos,lda_testing$posterior[,2],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)

multiclass.roc(testing$grupos,lda_testing$posterior[,3],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)

multiclass.roc(testing$grupos,lda_testing$posterior[,4],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)

multiclass.roc(testing$grupos,lda_testing$posterior[,5],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)

multiclass.roc(testing$grupos,lda_testing$posterior[,6],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)

multiclass.roc(testing$grupos,lda_testing$posterior[,1],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)

multiclass.roc(testing$grupos,lda_testing$posterior[1,],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)

multiclass.roc(testing$grupos,lda_testing$posterior[1,1],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)

multiclass.roc(testing$grupos,lda_testing$posterior[,2],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)
lda_testing$posterior[,2]

lda_testing$posterior

multiclass.roc(testing$grupos,lda_testing$posterior[,3],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)


multiclass.roc(testing$grupos,lda_testing$posterior[,3],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = F)


multiclass.roc(testing$grupos,lda_testing$posterior[,3],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = F)


multiclass.roc(testing$grupos,lda_testing$posterior[,3],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)


multiclass.roc(testing$grupos,lda_predictionnovo$posterior[,3],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)


multiclass.roc(scent$grupos,lda_predictionnovo$posterior[,3],plot=TRUE, legacy.axes = TRUE,
               percent =TRUE, xlab="False Positive Percentage", ylab="True Positive Percentage", colorize = T)