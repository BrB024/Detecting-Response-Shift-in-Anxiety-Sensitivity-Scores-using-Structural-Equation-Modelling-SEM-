#Step 2 Oort (2005): Measurement model with all possible constraints (testing no-response shift)
MOD2_STAT_ANX_T1_T2 = '
    # 1. FACTOR LOADINGS (constrained equal across time = no reconceptualization)
    PHYS1 =~ l3*T1asi3  + l4*T1asi4   + l7*T1asi7   + l8*T1asi8   + l12*T1asi12 + l15*T1asi15
    COG1  =~ l2*T1asi2  + l5*T1asi5   + l10*T1asi10 + l14*T1asi14 + l16*T1asi16 + l18*T1asi18
    SOC1  =~ l1*T1asi1 + l6*T1asi6   + l9*T1asi9   + l11*T1asi11 + l13*T1asi13 + l17*T1asi17
    
    PHYS2 =~  l3*T2asi3 + l4*T2asi4   + l7*T2asi7   + l8*T2asi8   + l12*T2asi12 + l15*T2asi15
    COG2  =~  l2*T2asi2 +l5*T2asi5   + l10*T2asi10 + l14*T2asi14 + l16*T2asi16 + l18*T2asi18
    SOC2  =~  l1*T2asi1+ l6*T2asi6   + l9*T2asi9   + l11*T2asi11 + l13*T2asi13 + l17*T2asi17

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

MOD2_STAT_ANX_T1_T2_OUT <- cfa(MOD2_STAT_ANX_T1_T2,
                               data=Stat_Anx_clean,
                               std.lv = TRUE,
                               missing = "fiml"
)


summary(MOD2_STAT_ANX_T1_T2_OUT, fit.measures = TRUE, standardized = TRUE)
lavTestLRT(MOD1_STAT_ANX_T1_T2_11_OUT, MOD2_STAT_ANX_T1_T2_OUT)
lavTestScore(MOD2_STAT_ANX_T1_T2_OUT)
parTable(MOD2_STAT_ANX_T1_T2_OUT)[126:155, c("id","lhs","op","rhs","label","free","ustart","est")]


lavaan::lav_model_vcov(MOD1_STAT_ANX_T1_T2_11_OUT)
# or more usefully:
parTable(MOD2_STAT_ANX_T1_T2_OUT)[parTable(MOD2_STAT_ANX_T1_T2_OUT)$op=="==",]
parTable(MOD2_STAT_ANX_T1_T2_OUT)[1:155, c("id","lhs","op","rhs","label","free","ustart","est")]

# modification indices
modindic2 <- modificationIndices(MOD2_STAT_ANX_T1_T2_OUT)
modindic2[order(modindic$mi,decreasing=TRUE),][1:10,] 

# residuals
resid(MOD1_STAT_ANX_T1_T2_OUT,type="cor")

anova(MOD1_STAT_ANX_T1_T2_OUT, MOD2_STAT_ANX_T1_T2_OUT)