#Step 3 Oort (2005): itterive release of constraints
#BASELINE:
MOD30_STAT_ANX_T1_T2 = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ NA*T1asi3 + l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15*T1asi15
    COG1  =~ NA*T1asi2 + l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ NA*T1asi1  + l1*T1asi1 + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ NA*T2asi3  + l3*T2asi3 + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15*T2asi15
    COG2  =~ NA*T2asi2 + l2*T2asi2 +l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ NA*T2asi1   + l1*T2asi1+ l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1*1;  T2asi1  ~ i1*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9*1;  T2asi9  ~ i9*1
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
    T1asi3  ~~ v3*T1asi3;  T2asi3  ~~ v3*T2asi3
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
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ NA*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ NA*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ NA*SOC2

    PHYS1 ~ 0*1; PHYS2 ~ NA*1
    COG1  ~ 0*1; COG2  ~ NA*1
    SOC1  ~ 0*1; SOC2  ~ NA*1
'



MOD30_STAT_ANX_T1_T2_OUT <- cfa(MOD30_STAT_ANX_T1_T2,
                                data=Stat_Anx_clean,
                                std.lv = TRUE,
                                missing = "fiml")

summary(MOD30_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD1_STAT_ANX_T1_T2_11_OUT, MOD30_STAT_ANX_T1_T2_OUT)
lavTestScore(MOD30_STAT_ANX_T1_T2_OUT)
parTable(MOD30_STAT_ANX_T1_T2_OUT)[c(6, 53, 77), ]



scores_mod2 <- lavTestScore(MOD30_STAT_ANX_T1_T2_OUT)$uni
scores_mod2[scores_mod2$p.value < .05, ]
pt <- parTable(MOD30_STAT_ANX_T1_T2_OUT)[, c("id", "lhs", "op", "rhs", "label", "plabel")]
pt[pt$plabel %in% c(".p6.", ".p24.", ".p53.", ".p54.", ".p77.", ".p78."), ]

#6   6  PHYS1-2 =~ T1-2asi15 X2=9.255  df=1   p-value=0.002
#>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>

MOD31_STAT_ANX_T1_T2 = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1*1;  T2asi1  ~ i1*1
    T1asi2  ~ i2*1;  T2asi2  ~ i2*1
    T1asi3  ~ i3*1;  T2asi3  ~ i3*1
    T1asi4  ~ i4*1;  T2asi4  ~ i4*1
    T1asi5  ~ i5*1;  T2asi5  ~ i5*1
    T1asi6  ~ i6*1;  T2asi6  ~ i6*1
    T1asi7  ~ i7*1;  T2asi7  ~ i7*1
    T1asi8  ~ i8*1;  T2asi8  ~ i8*1
    T1asi9  ~ i9*1;  T2asi9  ~ i9*1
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
    T1asi3  ~~ v3*T1asi3;  T2asi3  ~~ v3*T2asi3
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
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ NA*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ NA*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ NA*SOC2

    PHYS1 ~ 0*1; PHYS2 ~ 1
    COG1  ~ 0*1; COG2  ~ 1
    SOC1  ~ 0*1; SOC2  ~ 1
'



MOD31_STAT_ANX_T1_T2_OUT <- cfa(MOD31_STAT_ANX_T1_T2,
                                data=Stat_Anx_clean,
                                std.lv = TRUE,
                                missing = "fiml")

summary(MOD31_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD30_STAT_ANX_T1_T2_OUT, MOD31_STAT_ANX_T1_T2_OUT)


scores_mod31 <- lavTestScore(MOD31_STAT_ANX_T1_T2_OUT)$uni
scores_mod31[scores_mod31$p.value < .05, ]

pt_mod31 <- parTable(MOD31_STAT_ANX_T1_T2_OUT)[, c("id", "lhs", "op", "rhs", "label", "plabel")]
pt_mod31[pt_mod31$plabel %in% c(".p53.", ".p54.", ".p77.", ".p78"), ]

#53   T1-2asi9 ~1 X2=4.801  df=1   p-value=0.028
#>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
MOD32_STAT_ANX_T1_T2 = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15a*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1  + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~ l3*T2asi3  + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15b*T2asi15
    COG2  =~ l2*T2asi2  + l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~ l1*T2asi1  + l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

    # 2. INTERCEPTS (constrained equal across time = no recalibration)
    T1asi1  ~ i1*1;  T2asi1  ~ i1*1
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

    # 3. RESIDUAL VARIANCES (constrained equal)
    T1asi1  ~~ v1*T1asi1;  T2asi1  ~~ v1*T2asi1
    T1asi2  ~~ v2*T1asi2;  T2asi2  ~~ v2*T2asi2
    T1asi3  ~~ v3*T1asi3;  T2asi3  ~~ v3*T2asi3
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
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ NA*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ NA*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ NA*SOC2

    PHYS1 ~ 0*1; PHYS2 ~ 1
    COG1  ~ 0*1; COG2  ~ 1
    SOC1  ~ 0*1; SOC2  ~ 1
'



MOD32_STAT_ANX_T1_T2_OUT <- cfa(MOD32_STAT_ANX_T1_T2,
                                data=Stat_Anx_clean,
                                std.lv = TRUE,
                                missing = "fiml")

summary(MOD32_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD31_STAT_ANX_T1_T2_OUT, MOD32_STAT_ANX_T1_T2_OUT)


scores_mod32 <- lavTestScore(MOD32_STAT_ANX_T1_T2_OUT)$uni
scores_mod32[scores_mod32$p.value < .05, ]

pt_mod32 <- parTable(MOD32_STAT_ANX_T1_T2_OUT)[, c("id", "lhs", "op", "rhs", "label", "plabel")]
pt_mod32[pt_mod32$plabel %in% c(".p38.", ".p37.", ".p77.", ".p78."), ]

#37 T1-2asi1 ~1  X2=4.041  df=1   p-value=0.044
#>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>model3.3

MOD33_STAT_ANX_T1_T2 = '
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
    T1asi3  ~~ v3*T1asi3;  T2asi3  ~~ v3*T2asi3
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
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ NA*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ NA*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ NA*SOC2

    PHYS1 ~ 0*1; PHYS2 ~ 1
    COG1  ~ 0*1; COG2  ~ 1
    SOC1  ~ 0*1; SOC2  ~ 1
'
MOD33_STAT_ANX_T1_T2_OUT <- cfa(MOD33_STAT_ANX_T1_T2,
                                data=Stat_Anx_clean,
                                std.lv = TRUE,
                                missing = "fiml")

summary(MOD33_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD32_STAT_ANX_T1_T2_OUT, MOD33_STAT_ANX_T1_T2_OUT)


scores_mod33 <- lavTestScore(MOD33_STAT_ANX_T1_T2_OUT)$uni
scores_mod33[scores_mod33$p.value < .05, ]

pt_mod33 <- parTable(MOD33_STAT_ANX_T1_T2_OUT)[, c("id", "lhs", "op", "rhs", "label", "plabel")]
pt_mod33[pt_mod33$plabel %in% c(".p77.", ".p78."), ]

#36 T1asi3 ~~ T1asi3 X2=4.042  df=1   p-value=0.044
#>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>model3.4

MOD34_STAT_ANX_T1_T2 = '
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
    PHYS1 ~~ 1*PHYS1; PHYS2 ~~ NA*PHYS2
    COG1  ~~ 1*COG1;  COG2  ~~ NA*COG2
    SOC1  ~~ 1*SOC1;  SOC2  ~~ NA*SOC2

    PHYS1 ~ 0*1; PHYS2 ~ 1
    COG1  ~ 0*1; COG2  ~ 1
    SOC1  ~ 0*1; SOC2  ~ 1
'
MOD34_STAT_ANX_T1_T2_OUT <- cfa(MOD34_STAT_ANX_T1_T2,
                                data=Stat_Anx_clean,
                                std.lv = TRUE,
                                missing = "fiml")

summary(MOD34_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD33_STAT_ANX_T1_T2_OUT, MOD34_STAT_ANX_T1_T2_OUT)


scores_mod34 <- lavTestScore(MOD34_STAT_ANX_T1_T2_OUT)$uni
scores_mod34[scores_mod34$p.value < .05, ]



lavTestLRT(MOD30_STAT_ANX_T1_T2_OUT, MOD34_STAT_ANX_T1_T2_OUT)



#Comparing models
summary(MOD30_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
summary(MOD31_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
summary(MOD32_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
summary(MOD33_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
summary(MOD34_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)



#compare all
lavTestLRT(MOD30_STAT_ANX_T1_T2_OUT,
           MOD31_STAT_ANX_T1_T2_OUT,
           MOD32_STAT_ANX_T1_T2_OUT,
           MOD33_STAT_ANX_T1_T2_OUT,
           MOD34_STAT_ANX_T1_T2_OUT)
