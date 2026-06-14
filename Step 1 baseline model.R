#Step 1 Oort (2005): Measurement model with no constraints
#common factor means and common factor variances are constrained the rest is free

MOD1_STAT_ANX_T1_T2_10 = '
    PHYS1 =~ T1asi3 + T1asi4 + T1asi7 + T1asi8 + T1asi12 + T1asi15
    COG1  =~ T1asi2 + T1asi5 + T1asi10 + T1asi14 + T1asi16 + T1asi18
    SOC1  =~ T1asi1 + T1asi6 + T1asi9 + T1asi11 + T1asi13 + T1asi17
    
    PHYS2 =~ T2asi3 + T2asi4 + T2asi7 + T2asi8 + T2asi12 + T2asi15
    COG2  =~ T2asi2 + T2asi5 + T2asi10 + T2asi14 + T2asi16 + T2asi18
    SOC2  =~ T2asi1 + T2asi6 + T2asi9 + T2asi11 + T2asi13 + T2asi17
    
    	# common factor variance
			PHYS1 ~~ 1*PHYS1
			COG1 ~~ 1*COG1
			SOC1 ~~ 1*SOC1
			PHYS2 ~~ 1*PHYS2
			COG2 ~~ 1*COG2
			SOC2 ~~ 1*SOC2

      # common factor mean
			PHYS1 ~ 0*1
			COG1 ~ 0*1
			SOC1 ~ 0*1
			
			#T2 means also fixed at 0 in Model 1
			PHYS2 ~ 0*1
			COG2 ~ 0*1
			SOC2 ~ 0*1
			
			#residual factor covariances
      T1asi1 ~~ T2asi1
      T1asi2 ~~ T2asi2
      T1asi3 ~~ T2asi3
      T1asi4 ~~ T2asi4
      T1asi5 ~~ T2asi5
      T1asi6 ~~ T2asi6
      T1asi7 ~~ T2asi7
      T1asi8 ~~ T2asi8
      T1asi9 ~~ T2asi9
      T1asi10 ~~ T2asi10
      T1asi11 ~~ T2asi11
      T1asi12 ~~ T2asi12
      T1asi13 ~~ T2asi13
      T1asi14 ~~ T2asi14
      T1asi15 ~~ T2asi15
      T1asi16 ~~ T2asi16
      T1asi17 ~~ T2asi17
      T1asi18 ~~ T2asi18
    '

#performing CFA
MOD1_STAT_ANX_T1_T2_10_OUT <- cfa(MOD1_STAT_ANX_T1_T2_10,
                                  data=Stat_Anx_clean,
                                  std.lv = TRUE,
                                  missing = "fiml"
)

# output
summary(MOD1_STAT_ANX_T1_T2_10_OUT, fit.measures=TRUE, standardized=TRUE)

#visualize
semPaths(MOD1_STAT_ANX_T1_T2_10_OUT,whatLabels="par")

#results of base model ########################################################
#Number of model parameters                       141

#Number of observations                           423
#Number of missing patterns                        37

#Test statistic                               933.045
#Degrees of freedom                               561
#P-value (Chi-square)                           0.000

#Robust Comparative Fit Index (CFI)             0.952
#Robust Tucker-Lewis Index (TLI)                0.946

#RMSEA                                          0.040
#90 Percent confidence interval - lower         0.035
#90 Percent confidence interval - upper         0.044
#P-value H_0: RMSEA <= 0.050                    1.000
#P-value H_0: RMSEA >= 0.080                    0.000

#Modification indeces
modindic <- modificationIndices(MOD1_STAT_ANX_T1_T2_10_OUT)
modindic[order(modindic$mi,decreasing=TRUE),][1:10,] 
#        lhs op     rhs     mi    epc sepc.lv sepc.all sepc.nox
#523  T1asi2 ~~  T1asi5 38.942  0.282   0.282    0.328    0.328
#880  T2asi2 ~~  T2asi5 26.025  0.226   0.226    0.304    0.304

#items 2 and 5 are both part of the cognitive subscale, however they are unique in this subscale since
#they both mentioned tasks
#2: When I cannot keep my mind on a task, I worry that I might be going crazy.
#5: It scares me when I am unable to keep my mind on a task

# residuals
residuals_out <- resid(MOD1_STAT_ANX_T1_T2_OUT, type = "cor")


####Model####
#####Two#####
MOD1_STAT_ANX_T1_T2_11 = '
    PHYS1 =~ T1asi3 + T1asi4 + T1asi7 + T1asi8 + T1asi12 + T1asi15
    COG1  =~ T1asi2 + T1asi5 + T1asi10 + T1asi14 + T1asi16 + T1asi18
    SOC1  =~ T1asi1 + T1asi6 + T1asi9 + T1asi11 + T1asi13 + T1asi17
    
    PHYS2 =~ T2asi3 + T2asi4 + T2asi7 + T2asi8 + T2asi12 + T2asi15
    COG2  =~ T2asi2 + T2asi5 + T2asi10 + T2asi14 + T2asi16 + T2asi18
    SOC2  =~ T2asi1 + T2asi6 + T2asi9 + T2asi11 + T2asi13 + T2asi17
    
    	# common factor variance
			PHYS1 ~~ 1*PHYS1
			COG1 ~~ 1*COG1
			SOC1 ~~ 1*SOC1
			PHYS2 ~~ 1*PHYS2
			COG2 ~~ 1*COG2
			SOC2 ~~ 1*SOC2

      # common factor mean
			PHYS1 ~ 0*1
			COG1 ~ 0*1
			SOC1 ~ 0*1
			
			#T2 means also fixed at 0 in Model 1
			PHYS2 ~ 0*1
			COG2 ~ 0*1
			SOC2 ~ 0*1
			
			#residual factor covariances
      T1asi1 ~~ T2asi1
      T1asi2 ~~ T2asi2
      T1asi3 ~~ T2asi3
      T1asi4 ~~ T2asi4
      T1asi5 ~~ T2asi5
      T1asi6 ~~ T2asi6
      T1asi7 ~~ T2asi7
      T1asi8 ~~ T2asi8
      T1asi9 ~~ T2asi9
      T1asi10 ~~ T2asi10
      T1asi11 ~~ T2asi11
      T1asi12 ~~ T2asi12
      T1asi13 ~~ T2asi13
      T1asi14 ~~ T2asi14
      T1asi15 ~~ T2asi15
      T1asi16 ~~ T2asi16
      T1asi17 ~~ T2asi17
      T1asi18 ~~ T2asi18
      
      
      #additional factos
      T1asi2 ~~ T1asi5 
      T2asi2 ~~ T2asi5'

#performing CFA
MOD1_STAT_ANX_T1_T2_11_OUT <- cfa(MOD1_STAT_ANX_T1_T2_11,
                                  data=Stat_Anx_clean,
                                  std.lv = TRUE,
                                  missing = "fiml"
)

# output
summary(MOD1_STAT_ANX_T1_T2_11_OUT, fit.measures=TRUE, standardized=TRUE)


#Number of model parameters                       143

#Number of observations                           423
#Number of missing patterns                        37

#Test statistic                               870.188
#Degrees of freedom                               559
#P-value (Chi-square)                           0.000

#Comparative Fit Index (CFI)                    0.960
#Tucker-Lewis Index (TLI)                       0.955

#RMSEA                                          0.036
#90 Percent confidence interval - lower         0.032
#90 Percent confidence interval - upper         0.041
#P-value H_0: RMSEA <= 0.050                    1.000
#P-value H_0: RMSEA >= 0.080                    0.000




modindic <- modificationIndices(MOD1_STAT_ANX_T1_T2_11_OUT)
modindic[order(modindic$mi,decreasing=TRUE),][1:10,] 

anova(MOD1_STAT_ANX_T1_T2_10_OUT, MOD1_STAT_ANX_T1_T2_11_OUT)
lavTestLRT(MOD1_STAT_ANX_T1_T2_10_OUT, MOD1_STAT_ANX_T1_T2_11_OUT)

#visualize
semPaths(MOD1_STAT_ANX_T1_T2_11_OUT,whatLabels="par")

# modification indices
modindic <- modificationIndices(MOD1_STAT_ANX_T1_T2_OUT)
modindic[order(modindic$mi,decreasing=TRUE),][1:10,] 

# residuals
resid(MOD1_STAT_ANX_T1_T2_OUT,type="cor")





