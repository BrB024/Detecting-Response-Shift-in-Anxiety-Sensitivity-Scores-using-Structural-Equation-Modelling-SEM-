#Step 4 Oort (2005): Measurering true change
MOD4_STAT_ANX_T1_T2 = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1a*1;  T2asi1  ~ i1b*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9a*1;  T2asi9  ~ i9b*1
    T1asi10 ~ i10*1; T2asi10 ~ i10*1
    T1asi11 ~ i11*1; T2asi11 ~ i11*1
    T1asi12 ~ i12*1; T2asi12 ~ i12*1
    T1asi13 ~ i13*1; T2asi13 ~ i13*1
    T1asi14 ~ i14*1; T2asi14 ~ i14*1
    T1asi15 ~ i15*1; T2asi15 ~ i15*1
    T1asi16 ~ i16*1; T2asi16 ~ i16*1
    T1asi17 ~ i17*1; T2asi17 ~ i17*1
    T1asi18 ~ i18*1; T2asi18 ~ i18*1

    # 3. RESIDUAL VARIANCES (constrained equal across time = no reprioritization)
    T1asi1  ~~ v1*T1asi1;  T2asi1  ~~ v1*T2asi1
    T1asi2  ~~ v2*T1asi2;  T2asi2  ~~ v2*T2asi2
    T1asi3  ~~ v3a*T1asi3;  T2asi3  ~~ v3b*T2asi3
    T1asi4  ~~ v4*T1asi4;  T2asi4  ~~ v4*T2asi4
    T1asi5  ~~ v5*T1asi5;  T2asi5  ~~ v5*T2asi5
    T1asi6  ~~ v6*T1asi6;  T2asi6  ~~ v6*T2asi6
    T1asi7  ~~ v7*T1asi7;  T2asi7  ~~ v7*T2asi7
    T1asi8  ~~ v8*T1asi8;  T2asi8  ~~ v8*T2asi8
    T1asi9  ~~ v9*T1asi9;  T2asi9  ~~ v9*T2asi9
    T1asi10 ~~ v10*T1asi10; T2asi10 ~~ v10*T2asi10
    T1asi11 ~~ v11*T1asi11; T2asi11 ~~ v11*T2asi11
    T1asi12 ~~ v12*T1asi12; T2asi12 ~~ v12*T2asi12
    T1asi13 ~~ v13*T1asi13; T2asi13 ~~ v13*T2asi13
    T1asi14 ~~ v14*T1asi14; T2asi14 ~~ v14*T2asi14
    T1asi15 ~~ v15*T1asi15; T2asi15 ~~ v15*T2asi15
    T1asi16 ~~ v16*T1asi16; T2asi16 ~~ v16*T2asi16
    T1asi17 ~~ v17*T1asi17; T2asi17 ~~ v17*T2asi17
    T1asi18 ~~ v18*T1asi18; T2asi18 ~~ v18*T2asi18

    # 4. RESIDUAL COVARIANCES (carried over from baseline unchanged)
    T1asi1  ~~ T2asi1;  T1asi2  ~~ T2asi2;  T1asi3  ~~ T2asi3
    T1asi4  ~~ T2asi4;  T1asi5  ~~ T2asi5;  T1asi6  ~~ T2asi6
    T1asi7  ~~ T2asi7;  T1asi8  ~~ T2asi8;  T1asi9  ~~ T2asi9
    T1asi10 ~~ T2asi10; T1asi11 ~~ T2asi11; T1asi12 ~~ T2asi12
    T1asi13 ~~ T2asi13; T1asi14 ~~ T2asi14; T1asi15 ~~ T2asi15
    T1asi16 ~~ T2asi16; T1asi17 ~~ T2asi17; T1asi18 ~~ T2asi18

    # additional correlated residuals from baseline (carried over unchanged)
    T1asi2 ~~ T1asi5
    T2asi2 ~~ T2asi5

    # 5. LATENT VARIANCES AND MEANS (fixed for identification)
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ 1*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ 1*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ 1*SOC2

    PHYS1 ~ 0*1; PHYS2 ~ 1
    COG1  ~ 0*1; COG2  ~ 1
    SOC1  ~ 0*1; SOC2  ~ 1
'




MOD4_STAT_ANX_T1_T2_OUT <- cfa(MOD4_STAT_ANX_T1_T2,
                               data=Stat_Anx_clean,
                               std.lv = TRUE,
                               missing = "fiml")

summary(MOD4_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD34_STAT_ANX_T1_T2_OUT, MOD4_STAT_ANX_T1_T2_OUT)
#chi-squared difference test was not significant MOD4_STAT_ANX_T1_T2_OUT  (606)= 919.09    diff= 2.1654       df= 3   p= 0.5388



MOD41_STAT_ANX_T1_T2 = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1a*1;  T2asi1  ~ i1b*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9a*1;  T2asi9  ~ i9b*1
    T1asi10 ~ i10*1; T2asi10 ~ i10*1
    T1asi11 ~ i11*1; T2asi11 ~ i11*1
    T1asi12 ~ i12*1; T2asi12 ~ i12*1
    T1asi13 ~ i13*1; T2asi13 ~ i13*1
    T1asi14 ~ i14*1; T2asi14 ~ i14*1
    T1asi15 ~ i15*1; T2asi15 ~ i15*1
    T1asi16 ~ i16*1; T2asi16 ~ i16*1
    T1asi17 ~ i17*1; T2asi17 ~ i17*1
    T1asi18 ~ i18*1; T2asi18 ~ i18*1

    # 3. RESIDUAL VARIANCES (constrained equal across time = no reprioritization)
    T1asi1  ~~ v1*T1asi1;  T2asi1  ~~ v1*T2asi1
    T1asi2  ~~ v2*T1asi2;  T2asi2  ~~ v2*T2asi2
    T1asi3  ~~ v3a*T1asi3;  T2asi3  ~~ v3b*T2asi3
    T1asi4  ~~ v4*T1asi4;  T2asi4  ~~ v4*T2asi4
    T1asi5  ~~ v5*T1asi5;  T2asi5  ~~ v5*T2asi5
    T1asi6  ~~ v6*T1asi6;  T2asi6  ~~ v6*T2asi6
    T1asi7  ~~ v7*T1asi7;  T2asi7  ~~ v7*T2asi7
    T1asi8  ~~ v8*T1asi8;  T2asi8  ~~ v8*T2asi8
    T1asi9  ~~ v9*T1asi9;  T2asi9  ~~ v9*T2asi9
    T1asi10 ~~ v10*T1asi10; T2asi10 ~~ v10*T2asi10
    T1asi11 ~~ v11*T1asi11; T2asi11 ~~ v11*T2asi11
    T1asi12 ~~ v12*T1asi12; T2asi12 ~~ v12*T2asi12
    T1asi13 ~~ v13*T1asi13; T2asi13 ~~ v13*T2asi13
    T1asi14 ~~ v14*T1asi14; T2asi14 ~~ v14*T2asi14
    T1asi15 ~~ v15*T1asi15; T2asi15 ~~ v15*T2asi15
    T1asi16 ~~ v16*T1asi16; T2asi16 ~~ v16*T2asi16
    T1asi17 ~~ v17*T1asi17; T2asi17 ~~ v17*T2asi17
    T1asi18 ~~ v18*T1asi18; T2asi18 ~~ v18*T2asi18

    # 4. RESIDUAL COVARIANCES (carried over from baseline unchanged)
    T1asi1  ~~ T2asi1;  T1asi2  ~~ T2asi2;  T1asi3  ~~ T2asi3
    T1asi4  ~~ T2asi4;  T1asi5  ~~ T2asi5;  T1asi6  ~~ T2asi6
    T1asi7  ~~ T2asi7;  T1asi8  ~~ T2asi8;  T1asi9  ~~ T2asi9
    T1asi10 ~~ T2asi10; T1asi11 ~~ T2asi11; T1asi12 ~~ T2asi12
    T1asi13 ~~ T2asi13; T1asi14 ~~ T2asi14; T1asi15 ~~ T2asi15
    T1asi16 ~~ T2asi16; T1asi17 ~~ T2asi17; T1asi18 ~~ T2asi18

    # additional correlated residuals from baseline (carried over unchanged)
    T1asi2 ~~ T1asi5
    T2asi2 ~~ T2asi5

    # 5. LATENT VARIANCES AND MEANS (fixed for identification)
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ 1*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ 1*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ 1*SOC2
    
    #factor means
    PHYS1 ~ 0*1; PHYS2 ~ 1
    COG1  ~ 0*1; COG2  ~ 1
    SOC1  ~ 0*1; SOC2  ~ 1
    
    #factor correlations
    PHYS1 ~~ pc*COG1
    PHYS2 ~~ pc*COG2

    PHYS1 ~~ ps*SOC1
    PHYS2 ~~ ps*SOC2

    COG1  ~~ cs*SOC1
    COG2  ~~ cs*SOC2
'
MOD41_STAT_ANX_T1_T2_OUT <- cfa(MOD41_STAT_ANX_T1_T2,
                               data=Stat_Anx_clean,
                               std.lv = TRUE,
                               missing = "fiml")

summary(MOD41_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD4_STAT_ANX_T1_T2_OUT, MOD41_STAT_ANX_T1_T2_OUT)
#NOT SIGNIFICANT: MOD41_STAT_ANX_T1_T2_OUT 609  923.06     3.9681        3     0.2649





MOD42_STAT_ANX_T1_T2 = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1a*1;  T2asi1  ~ i1b*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9a*1;  T2asi9  ~ i9b*1
    T1asi10 ~ i10*1; T2asi10 ~ i10*1
    T1asi11 ~ i11*1; T2asi11 ~ i11*1
    T1asi12 ~ i12*1; T2asi12 ~ i12*1
    T1asi13 ~ i13*1; T2asi13 ~ i13*1
    T1asi14 ~ i14*1; T2asi14 ~ i14*1
    T1asi15 ~ i15*1; T2asi15 ~ i15*1
    T1asi16 ~ i16*1; T2asi16 ~ i16*1
    T1asi17 ~ i17*1; T2asi17 ~ i17*1
    T1asi18 ~ i18*1; T2asi18 ~ i18*1

    # 3. RESIDUAL VARIANCES (constrained equal across time = no reprioritization)
    T1asi1  ~~ v1*T1asi1;  T2asi1  ~~ v1*T2asi1
    T1asi2  ~~ v2*T1asi2;  T2asi2  ~~ v2*T2asi2
    T1asi3  ~~ v3a*T1asi3;  T2asi3  ~~ v3b*T2asi3
    T1asi4  ~~ v4*T1asi4;  T2asi4  ~~ v4*T2asi4
    T1asi5  ~~ v5*T1asi5;  T2asi5  ~~ v5*T2asi5
    T1asi6  ~~ v6*T1asi6;  T2asi6  ~~ v6*T2asi6
    T1asi7  ~~ v7*T1asi7;  T2asi7  ~~ v7*T2asi7
    T1asi8  ~~ v8*T1asi8;  T2asi8  ~~ v8*T2asi8
    T1asi9  ~~ v9*T1asi9;  T2asi9  ~~ v9*T2asi9
    T1asi10 ~~ v10*T1asi10; T2asi10 ~~ v10*T2asi10
    T1asi11 ~~ v11*T1asi11; T2asi11 ~~ v11*T2asi11
    T1asi12 ~~ v12*T1asi12; T2asi12 ~~ v12*T2asi12
    T1asi13 ~~ v13*T1asi13; T2asi13 ~~ v13*T2asi13
    T1asi14 ~~ v14*T1asi14; T2asi14 ~~ v14*T2asi14
    T1asi15 ~~ v15*T1asi15; T2asi15 ~~ v15*T2asi15
    T1asi16 ~~ v16*T1asi16; T2asi16 ~~ v16*T2asi16
    T1asi17 ~~ v17*T1asi17; T2asi17 ~~ v17*T2asi17
    T1asi18 ~~ v18*T1asi18; T2asi18 ~~ v18*T2asi18

    # 4. RESIDUAL COVARIANCES (carried over from baseline unchanged)
    T1asi1  ~~ T2asi1;  T1asi2  ~~ T2asi2;  T1asi3  ~~ T2asi3
    T1asi4  ~~ T2asi4;  T1asi5  ~~ T2asi5;  T1asi6  ~~ T2asi6
    T1asi7  ~~ T2asi7;  T1asi8  ~~ T2asi8;  T1asi9  ~~ T2asi9
    T1asi10 ~~ T2asi10; T1asi11 ~~ T2asi11; T1asi12 ~~ T2asi12
    T1asi13 ~~ T2asi13; T1asi14 ~~ T2asi14; T1asi15 ~~ T2asi15
    T1asi16 ~~ T2asi16; T1asi17 ~~ T2asi17; T1asi18 ~~ T2asi18

    # additional correlated residuals from baseline (carried over unchanged)
    T1asi2 ~~ T1asi5
    T2asi2 ~~ T2asi5

    # 5. LATENT VARIANCES AND MEANS (fixed for identification)
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ 1*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ 1*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ 1*SOC2
    
    #factor means
    PHYS1 ~ 0*1; PHYS2 ~ 0*1
    COG1  ~ 0*1; COG2  ~ 0*1
    SOC1  ~ 0*1; SOC2  ~ 0*1
    
    #factor correlations
    PHYS1 ~~ pc*COG1
    PHYS2 ~~ pc*COG2

    PHYS1 ~~ ps*SOC1
    PHYS2 ~~ ps*SOC2

    COG1  ~~ cs*SOC1
    COG2  ~~ cs*SOC2
'
MOD42_STAT_ANX_T1_T2_OUT <- cfa(MOD42_STAT_ANX_T1_T2,
                                data=Stat_Anx_clean,
                                std.lv = TRUE,
                                missing = "fiml")

summary(MOD42_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD41_STAT_ANX_T1_T2_OUT, MOD42_STAT_ANX_T1_T2_OUT)
#SIGNIFICANT!!!: MOD42_STAT_ANX_T1_T2_OUT df=612  X2=934.04     diff X2=10.981    diff df=3    p=0.01183 *
#therefore we fix factorm means one by one to see which ones are untenable


MOD42a_FIX_PHYS_MEAN = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1a*1;  T2asi1  ~ i1b*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9a*1;  T2asi9  ~ i9b*1
    T1asi10 ~ i10*1; T2asi10 ~ i10*1
    T1asi11 ~ i11*1; T2asi11 ~ i11*1
    T1asi12 ~ i12*1; T2asi12 ~ i12*1
    T1asi13 ~ i13*1; T2asi13 ~ i13*1
    T1asi14 ~ i14*1; T2asi14 ~ i14*1
    T1asi15 ~ i15*1; T2asi15 ~ i15*1
    T1asi16 ~ i16*1; T2asi16 ~ i16*1
    T1asi17 ~ i17*1; T2asi17 ~ i17*1
    T1asi18 ~ i18*1; T2asi18 ~ i18*1

    # 3. RESIDUAL VARIANCES (constrained equal across time = no reprioritization)
    T1asi1  ~~ v1*T1asi1;  T2asi1  ~~ v1*T2asi1
    T1asi2  ~~ v2*T1asi2;  T2asi2  ~~ v2*T2asi2
    T1asi3  ~~ v3a*T1asi3;  T2asi3  ~~ v3b*T2asi3
    T1asi4  ~~ v4*T1asi4;  T2asi4  ~~ v4*T2asi4
    T1asi5  ~~ v5*T1asi5;  T2asi5  ~~ v5*T2asi5
    T1asi6  ~~ v6*T1asi6;  T2asi6  ~~ v6*T2asi6
    T1asi7  ~~ v7*T1asi7;  T2asi7  ~~ v7*T2asi7
    T1asi8  ~~ v8*T1asi8;  T2asi8  ~~ v8*T2asi8
    T1asi9  ~~ v9*T1asi9;  T2asi9  ~~ v9*T2asi9
    T1asi10 ~~ v10*T1asi10; T2asi10 ~~ v10*T2asi10
    T1asi11 ~~ v11*T1asi11; T2asi11 ~~ v11*T2asi11
    T1asi12 ~~ v12*T1asi12; T2asi12 ~~ v12*T2asi12
    T1asi13 ~~ v13*T1asi13; T2asi13 ~~ v13*T2asi13
    T1asi14 ~~ v14*T1asi14; T2asi14 ~~ v14*T2asi14
    T1asi15 ~~ v15*T1asi15; T2asi15 ~~ v15*T2asi15
    T1asi16 ~~ v16*T1asi16; T2asi16 ~~ v16*T2asi16
    T1asi17 ~~ v17*T1asi17; T2asi17 ~~ v17*T2asi17
    T1asi18 ~~ v18*T1asi18; T2asi18 ~~ v18*T2asi18

    # 4. RESIDUAL COVARIANCES (carried over from baseline unchanged)
    T1asi1  ~~ T2asi1;  T1asi2  ~~ T2asi2;  T1asi3  ~~ T2asi3
    T1asi4  ~~ T2asi4;  T1asi5  ~~ T2asi5;  T1asi6  ~~ T2asi6
    T1asi7  ~~ T2asi7;  T1asi8  ~~ T2asi8;  T1asi9  ~~ T2asi9
    T1asi10 ~~ T2asi10; T1asi11 ~~ T2asi11; T1asi12 ~~ T2asi12
    T1asi13 ~~ T2asi13; T1asi14 ~~ T2asi14; T1asi15 ~~ T2asi15
    T1asi16 ~~ T2asi16; T1asi17 ~~ T2asi17; T1asi18 ~~ T2asi18

    # additional correlated residuals from baseline (carried over unchanged)
    T1asi2 ~~ T1asi5
    T2asi2 ~~ T2asi5

    # 5. LATENT VARIANCES AND MEANS (fixed for identification)
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ 1*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ 1*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ 1*SOC2
    
    #factor means
    PHYS1 ~ 0*1; PHYS2 ~ 0*1
    COG1  ~ 0*1; COG2  ~ 1
    SOC1  ~ 0*1; SOC2  ~ 1
    
    #factor correlations
    PHYS1 ~~ pc*COG1
    PHYS2 ~~ pc*COG2

    PHYS1 ~~ ps*SOC1
    PHYS2 ~~ ps*SOC2

    COG1  ~~ cs*SOC1
    COG2  ~~ cs*SOC2
'
MOD42_FIX_PHYS_MEAN_OUT <- cfa(MOD42a_FIX_PHYS_MEAN,
                                data=Stat_Anx_clean,
                                std.lv = TRUE,
                                missing = "fiml")

summary(MOD42_FIX_PHYS_MEAN_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD41_STAT_ANX_T1_T2_OUT, MOD42_FIX_PHYS_MEAN_OUT)
#                                                        Df  Chisq Chisq diff      Df diff Pr(>Chisq) 
#MARGINAL BUT NOT SIGNIFICANT: MOD42_FIX_PHYS_MEAN_OUT  610  926.67     3.6075        1    0.05752 .


MOD42a_FIX_COG_MEAN = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1a*1;  T2asi1  ~ i1b*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9a*1;  T2asi9  ~ i9b*1
    T1asi10 ~ i10*1; T2asi10 ~ i10*1
    T1asi11 ~ i11*1; T2asi11 ~ i11*1
    T1asi12 ~ i12*1; T2asi12 ~ i12*1
    T1asi13 ~ i13*1; T2asi13 ~ i13*1
    T1asi14 ~ i14*1; T2asi14 ~ i14*1
    T1asi15 ~ i15*1; T2asi15 ~ i15*1
    T1asi16 ~ i16*1; T2asi16 ~ i16*1
    T1asi17 ~ i17*1; T2asi17 ~ i17*1
    T1asi18 ~ i18*1; T2asi18 ~ i18*1

    # 3. RESIDUAL VARIANCES (constrained equal across time = no reprioritization)
    T1asi1  ~~ v1*T1asi1;  T2asi1  ~~ v1*T2asi1
    T1asi2  ~~ v2*T1asi2;  T2asi2  ~~ v2*T2asi2
    T1asi3  ~~ v3a*T1asi3;  T2asi3  ~~ v3b*T2asi3
    T1asi4  ~~ v4*T1asi4;  T2asi4  ~~ v4*T2asi4
    T1asi5  ~~ v5*T1asi5;  T2asi5  ~~ v5*T2asi5
    T1asi6  ~~ v6*T1asi6;  T2asi6  ~~ v6*T2asi6
    T1asi7  ~~ v7*T1asi7;  T2asi7  ~~ v7*T2asi7
    T1asi8  ~~ v8*T1asi8;  T2asi8  ~~ v8*T2asi8
    T1asi9  ~~ v9*T1asi9;  T2asi9  ~~ v9*T2asi9
    T1asi10 ~~ v10*T1asi10; T2asi10 ~~ v10*T2asi10
    T1asi11 ~~ v11*T1asi11; T2asi11 ~~ v11*T2asi11
    T1asi12 ~~ v12*T1asi12; T2asi12 ~~ v12*T2asi12
    T1asi13 ~~ v13*T1asi13; T2asi13 ~~ v13*T2asi13
    T1asi14 ~~ v14*T1asi14; T2asi14 ~~ v14*T2asi14
    T1asi15 ~~ v15*T1asi15; T2asi15 ~~ v15*T2asi15
    T1asi16 ~~ v16*T1asi16; T2asi16 ~~ v16*T2asi16
    T1asi17 ~~ v17*T1asi17; T2asi17 ~~ v17*T2asi17
    T1asi18 ~~ v18*T1asi18; T2asi18 ~~ v18*T2asi18

    # 4. RESIDUAL COVARIANCES (carried over from baseline unchanged)
    T1asi1  ~~ T2asi1;  T1asi2  ~~ T2asi2;  T1asi3  ~~ T2asi3
    T1asi4  ~~ T2asi4;  T1asi5  ~~ T2asi5;  T1asi6  ~~ T2asi6
    T1asi7  ~~ T2asi7;  T1asi8  ~~ T2asi8;  T1asi9  ~~ T2asi9
    T1asi10 ~~ T2asi10; T1asi11 ~~ T2asi11; T1asi12 ~~ T2asi12
    T1asi13 ~~ T2asi13; T1asi14 ~~ T2asi14; T1asi15 ~~ T2asi15
    T1asi16 ~~ T2asi16; T1asi17 ~~ T2asi17; T1asi18 ~~ T2asi18

    # additional correlated residuals from baseline (carried over unchanged)
    T1asi2 ~~ T1asi5
    T2asi2 ~~ T2asi5

    # 5. LATENT VARIANCES AND MEANS (fixed for identification)
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ 1*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ 1*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ 1*SOC2
    
    #factor means
    PHYS1 ~ 0*1; PHYS2 ~ 1
    COG1  ~ 0*1; COG2  ~ 0*1
    SOC1  ~ 0*1; SOC2  ~ 1
    
    #factor correlations
    PHYS1 ~~ pc*COG1
    PHYS2 ~~ pc*COG2

    PHYS1 ~~ ps*SOC1
    PHYS2 ~~ ps*SOC2

    COG1  ~~ cs*SOC1
    COG2  ~~ cs*SOC2
'
MOD42_FIX_COG_MEAN_OUT <- cfa(MOD42a_FIX_COG_MEAN,
                               data=Stat_Anx_clean,
                               std.lv = TRUE,
                               missing = "fiml")

summary(MOD42_FIX_COG_MEAN_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD41_STAT_ANX_T1_T2_OUT, MOD42_FIX_COG_MEAN_OUT)
#                                          Df  Chisq Chisq diff      Df diff Pr(>Chisq) 
#NOT SIGNIFICANT: MOD42_FIX_COG_MEAN_OUT   610  925.44     2.3766        1     0.1232




MOD42a_FIX_SOC_MEAN = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1a*1;  T2asi1  ~ i1b*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9a*1;  T2asi9  ~ i9b*1
    T1asi10 ~ i10*1; T2asi10 ~ i10*1
    T1asi11 ~ i11*1; T2asi11 ~ i11*1
    T1asi12 ~ i12*1; T2asi12 ~ i12*1
    T1asi13 ~ i13*1; T2asi13 ~ i13*1
    T1asi14 ~ i14*1; T2asi14 ~ i14*1
    T1asi15 ~ i15*1; T2asi15 ~ i15*1
    T1asi16 ~ i16*1; T2asi16 ~ i16*1
    T1asi17 ~ i17*1; T2asi17 ~ i17*1
    T1asi18 ~ i18*1; T2asi18 ~ i18*1

    # 3. RESIDUAL VARIANCES (constrained equal across time = no reprioritization)
    T1asi1  ~~ v1*T1asi1;  T2asi1  ~~ v1*T2asi1
    T1asi2  ~~ v2*T1asi2;  T2asi2  ~~ v2*T2asi2
    T1asi3  ~~ v3a*T1asi3;  T2asi3  ~~ v3b*T2asi3
    T1asi4  ~~ v4*T1asi4;  T2asi4  ~~ v4*T2asi4
    T1asi5  ~~ v5*T1asi5;  T2asi5  ~~ v5*T2asi5
    T1asi6  ~~ v6*T1asi6;  T2asi6  ~~ v6*T2asi6
    T1asi7  ~~ v7*T1asi7;  T2asi7  ~~ v7*T2asi7
    T1asi8  ~~ v8*T1asi8;  T2asi8  ~~ v8*T2asi8
    T1asi9  ~~ v9*T1asi9;  T2asi9  ~~ v9*T2asi9
    T1asi10 ~~ v10*T1asi10; T2asi10 ~~ v10*T2asi10
    T1asi11 ~~ v11*T1asi11; T2asi11 ~~ v11*T2asi11
    T1asi12 ~~ v12*T1asi12; T2asi12 ~~ v12*T2asi12
    T1asi13 ~~ v13*T1asi13; T2asi13 ~~ v13*T2asi13
    T1asi14 ~~ v14*T1asi14; T2asi14 ~~ v14*T2asi14
    T1asi15 ~~ v15*T1asi15; T2asi15 ~~ v15*T2asi15
    T1asi16 ~~ v16*T1asi16; T2asi16 ~~ v16*T2asi16
    T1asi17 ~~ v17*T1asi17; T2asi17 ~~ v17*T2asi17
    T1asi18 ~~ v18*T1asi18; T2asi18 ~~ v18*T2asi18

    # 4. RESIDUAL COVARIANCES (carried over from baseline unchanged)
    T1asi1  ~~ T2asi1;  T1asi2  ~~ T2asi2;  T1asi3  ~~ T2asi3
    T1asi4  ~~ T2asi4;  T1asi5  ~~ T2asi5;  T1asi6  ~~ T2asi6
    T1asi7  ~~ T2asi7;  T1asi8  ~~ T2asi8;  T1asi9  ~~ T2asi9
    T1asi10 ~~ T2asi10; T1asi11 ~~ T2asi11; T1asi12 ~~ T2asi12
    T1asi13 ~~ T2asi13; T1asi14 ~~ T2asi14; T1asi15 ~~ T2asi15
    T1asi16 ~~ T2asi16; T1asi17 ~~ T2asi17; T1asi18 ~~ T2asi18

    # additional correlated residuals from baseline (carried over unchanged)
    T1asi2 ~~ T1asi5
    T2asi2 ~~ T2asi5

    # 5. LATENT VARIANCES AND MEANS (fixed for identification)
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ 1*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ 1*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ 1*SOC2
    
    #factor means
    PHYS1 ~ 0*1; PHYS2 ~ 1
    COG1  ~ 0*1; COG2  ~ 1
    SOC1  ~ 0*1; SOC2  ~ 0*1
    
    #factor correlations
    PHYS1 ~~ pc*COG1
    PHYS2 ~~ pc*COG2

    PHYS1 ~~ ps*SOC1
    PHYS2 ~~ ps*SOC2

    COG1  ~~ cs*SOC1
    COG2  ~~ cs*SOC2
'
MOD42_FIX_SOC_MEAN_OUT <- cfa(MOD42a_FIX_SOC_MEAN,
                              data=Stat_Anx_clean,
                              std.lv = TRUE,
                              missing = "fiml")

summary(MOD42_FIX_SOC_MEAN_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD41_STAT_ANX_T1_T2_OUT, MOD42_FIX_SOC_MEAN_OUT)
#                                          Df  Chisq Chisq diff      Df diff Pr(>Chisq) 
#SIGNIFICANT!!!: MOD42_FIX_SOC_MEAN_OUT   610  933.84      10.78        1   0.001026 **





MOD43_STAT_ANX_T1_T2 = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1a*1;  T2asi1  ~ i1b*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9a*1;  T2asi9  ~ i9b*1
    T1asi10 ~ i10*1; T2asi10 ~ i10*1
    T1asi11 ~ i11*1; T2asi11 ~ i11*1
    T1asi12 ~ i12*1; T2asi12 ~ i12*1
    T1asi13 ~ i13*1; T2asi13 ~ i13*1
    T1asi14 ~ i14*1; T2asi14 ~ i14*1
    T1asi15 ~ i15*1; T2asi15 ~ i15*1
    T1asi16 ~ i16*1; T2asi16 ~ i16*1
    T1asi17 ~ i17*1; T2asi17 ~ i17*1
    T1asi18 ~ i18*1; T2asi18 ~ i18*1

    # 3. RESIDUAL VARIANCES (constrained equal across time = no reprioritization)
    T1asi1  ~~ v1*T1asi1;  T2asi1  ~~ v1*T2asi1
    T1asi2  ~~ v2*T1asi2;  T2asi2  ~~ v2*T2asi2
    T1asi3  ~~ v3a*T1asi3;  T2asi3  ~~ v3b*T2asi3
    T1asi4  ~~ v4*T1asi4;  T2asi4  ~~ v4*T2asi4
    T1asi5  ~~ v5*T1asi5;  T2asi5  ~~ v5*T2asi5
    T1asi6  ~~ v6*T1asi6;  T2asi6  ~~ v6*T2asi6
    T1asi7  ~~ v7*T1asi7;  T2asi7  ~~ v7*T2asi7
    T1asi8  ~~ v8*T1asi8;  T2asi8  ~~ v8*T2asi8
    T1asi9  ~~ v9*T1asi9;  T2asi9  ~~ v9*T2asi9
    T1asi10 ~~ v10*T1asi10; T2asi10 ~~ v10*T2asi10
    T1asi11 ~~ v11*T1asi11; T2asi11 ~~ v11*T2asi11
    T1asi12 ~~ v12*T1asi12; T2asi12 ~~ v12*T2asi12
    T1asi13 ~~ v13*T1asi13; T2asi13 ~~ v13*T2asi13
    T1asi14 ~~ v14*T1asi14; T2asi14 ~~ v14*T2asi14
    T1asi15 ~~ v15*T1asi15; T2asi15 ~~ v15*T2asi15
    T1asi16 ~~ v16*T1asi16; T2asi16 ~~ v16*T2asi16
    T1asi17 ~~ v17*T1asi17; T2asi17 ~~ v17*T2asi17
    T1asi18 ~~ v18*T1asi18; T2asi18 ~~ v18*T2asi18

    # 4. RESIDUAL COVARIANCES (carried over from baseline unchanged)
    T1asi1  ~~ T2asi1;  T1asi2  ~~ T2asi2;  T1asi3  ~~ T2asi3
    T1asi4  ~~ T2asi4;  T1asi5  ~~ T2asi5;  T1asi6  ~~ T2asi6
    T1asi7  ~~ T2asi7;  T1asi8  ~~ T2asi8;  T1asi9  ~~ T2asi9
    T1asi10 ~~ T2asi10; T1asi11 ~~ T2asi11; T1asi12 ~~ T2asi12
    T1asi13 ~~ T2asi13; T1asi14 ~~ T2asi14; T1asi15 ~~ T2asi15
    T1asi16 ~~ T2asi16; T1asi17 ~~ T2asi17; T1asi18 ~~ T2asi18

    # additional correlated residuals from baseline (carried over unchanged)
    T1asi2 ~~ T1asi5
    T2asi2 ~~ T2asi5

    # 5. LATENT VARIANCES AND MEANS (fixed for identification)
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ 1*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ 1*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ 1*SOC2
    
    #factor means
    PHYS1 ~ 0*1; PHYS2 ~ 0*1
    COG1  ~ 0*1; COG2  ~ 0*1
    SOC1  ~ 0*1; SOC2  ~ 1
    
    #factor correlations
    PHYS1 ~~ pc*COG1
    PHYS2 ~~ pc*COG2

    PHYS1 ~~ ps*SOC1
    PHYS2 ~~ ps*SOC2

    COG1  ~~ cs*SOC1
    COG2  ~~ cs*SOC2
'

MOD43_STAT_ANX_T1_T2_OUT <- cfa(MOD43_STAT_ANX_T1_T2,
                              data=Stat_Anx_clean,
                              std.lv = TRUE,
                              missing = "fiml")

summary(MOD43_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD41_STAT_ANX_T1_T2_OUT, MOD43_STAT_ANX_T1_T2_OUT)






