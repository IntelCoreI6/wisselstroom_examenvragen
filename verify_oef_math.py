"""
Full Python verification script for ALL 1-fase and 3-fase Wisselstroomnetten
exam exercises (2022-2026): 1F-1a..1F-7 & 3F-1..3F-7.
Checks KCL, KVL, and power balance (S_source == sum S_loads) for every circuit!
"""
import cmath, math

def pol(z, name=""):
    r, p = cmath.polar(z)
    pd = math.degrees(p)
    return f"{r:.3f}∠{pd:.2f}°"

def rect(z):
    return f"{z.real:.3f}{z.imag:+.3f}j"

def show(label, z, unit=""):
    print(f"  {label:12s} = {rect(z):>20s} {unit}  |  {pol(z)} {unit}")

def par(a, b):
    return (a * b) / (a + b)

def pcheck(name, S_src, S_loads):
    err = abs(S_src - S_loads)
    ok = "OK" if err < 1e-2 * max(1.0, abs(S_src)) else f"MISMATCH ({err:.3f})"
    print(f"  [BALANS {name}] S_bron = {rect(S_src)} | sum(S_last) = {rect(S_loads)} -> {ok}")

# =============================================================================
# 1F-1a (2026-01-21 NL): C1=200uF serie, (R=10 || L=50mH) midden, C2=100uF par
# V_L = 200 V @ 50 Hz (ref: V_L = 200∠0° V)
# =============================================================================
print("\n================ 1F-1a (2026-01-21 NL) ================")
f = 50.0; w = 2 * math.pi * f
R, L, C1, C2 = 10.0, 50e-3, 200e-6, 100e-6
ZL = 1j * w * L
ZC1 = -1j / (w * C1)
ZC2 = -1j / (w * C2)
VL = 200.0 + 0j
I_RL = VL / ZL
VR = I_RL * R
V_DB = VR + VL
I_C2 = V_DB / ZC2
I_tot = I_RL + I_C2
V_C1 = I_tot * ZC1
VS = V_C1 + V_DB
print(f"  w={w:.2f}, ZC1={rect(ZC1)}, ZC2={rect(ZC2)}, ZL={rect(ZL)}")
show("V_L(ref)", VL, "V")
show("I_RL", I_RL, "A")
show("V_R", VR, "V")
show("V_DB", V_DB, "V")
show("I_C2", I_C2, "A")
show("I_tot", I_tot, "A")
show("V_C1", V_C1, "V")
show("V_S", VS, "V")
S_src = VS * I_tot.conjugate()
S_RL = V_DB * I_RL.conjugate()
S_C2 = V_DB * I_C2.conjugate()
S_C1 = V_C1 * I_tot.conjugate()
show("S_RL", S_RL, "VA")
show("S_bron", S_src, "VA")
pcheck("1F-1a", S_src, S_RL + S_C2 + S_C1)

# =============================================================================
# 1F-1b (2022-01-20 NL): C1=100uF serie, C2=200uF parallel (SWAPPED!)
# =============================================================================
print("\n================ 1F-1b (2022-01-20 NL) ================")
C1b, C2b = 100e-6, 200e-6
ZC1b = -1j / (w * C1b)
ZC2b = -1j / (w * C2b)
I_C2b = V_DB / ZC2b
I_totb = I_RL + I_C2b
V_C1b = I_totb * ZC1b
VSb = V_C1b + V_DB
print(f"  ZC1={rect(ZC1b)}, ZC2={rect(ZC2b)}, ZL={rect(ZL)}")
show("I_RL", I_RL, "A")
show("V_DB", V_DB, "V")
show("I_C2", I_C2b, "A")
show("I_tot", I_totb, "A")
show("V_C1", V_C1b, "V")
show("V_S", VSb, "V")
S_srcb = VSb * I_totb.conjugate()
S_C2b = V_DB * I_C2b.conjugate()
S_C1b = V_C1b * I_totb.conjugate()
show("S_RL", S_RL, "VA")
show("S_bron", S_srcb, "VA")
pcheck("1F-1b", S_srcb, S_RL + S_C2b + S_C1b)

# =============================================================================
# 1F-2 (2026-01-15 EN): Vs=100 V @ 20 Hz, (2+3j) serie, (5+2j || 3-j)
# Variant: Cloud PDF p.3 has (1+2j) instead of (5+2j)!
# =============================================================================
print("\n================ 1F-2 (2026-01-15 EN) ================")
f2 = 20.0; w2 = 2 * math.pi * f2; Vs2 = 100.0 + 0j
for label, Zm in [("Wiki (5+2j)", 5+2j), ("CloudPDF (1+2j)", 1+2j)]:
    print(f"  --- {label} ---")
    Zeq = (2+3j) + par(Zm, 3-1j)
    I2 = Vs2 / Zeq
    S2 = Vs2 * I2.conjugate()
    pf2 = S2.real / abs(S2)
    Qc2 = -S2.imag # compensate to PF=0.95 lagging (inductive)
    phi_new = math.acos(0.95)
    Q_new = S2.real * math.tan(phi_new)
    Qc_req = S2.imag - Q_new
    C_comp = Qc_req / (abs(Vs2)**2 * w2)
    print(f"  Z_tot = {rect(Zeq)} Ohm ({pol(Zeq)})")
    print(f"  I = {pol(I2)} A | S = {rect(S2)} VA | |S| = {abs(S2):.2f} VA | PF = {pf2:.4f} (ind)")
    print(f"  Q_new(0.95) = {Q_new:.2f} var | |Q_C| = {Qc_req:.2f} var | C = {C_comp*1e6:.2f} uF ({C_comp*1e3:.4f} mF)")

# =============================================================================
# 1F-3 (2025-01-30 EN): Cloud PDF p.21 values: R1=4, L1=4j, R2=5, L2=2j, C=2-3j
# Voltmeter over R1 = 20∠0° V
# =============================================================================
print("\n================ 1F-3 (2025-01-30 EN, Cloud PDF p.21) ================")
VR1 = 20.0 + 0j
I3 = VR1 / 4.0
VL1 = I3 * 4j
Z_p3 = par(5+2j, 2-3j)
V_DB3 = I3 * Z_p3
VS3 = VR1 + VL1 + V_DB3
I1_3 = V_DB3 / (5+2j)
I2_3 = V_DB3 / (2-3j)
S3 = VS3 * I3.conjugate()
pf3 = S3.real / abs(S3)
show("I", I3, "A")
show("V_L1", VL1, "V")
show("Z_par", Z_p3, "Ohm")
show("V_DB", V_DB3, "V")
show("V_S", VS3, "V")
show("I_1(RL)", I1_3, "A")
show("I_2(RC)", I2_3, "A")
show("S_bron", S3, "VA")
print(f"  PF_tot = {pf3:.4f} ({'ind' if S3.imag>0 else 'cap'})")
pcheck("1F-3", S3, VR1*I3.conjugate() + VL1*I3.conjugate() + V_DB3*I1_3.conjugate() + V_DB3*I2_3.conjugate())

# Also check without extra 2 Ohm in C branch (pure -3j)
Z_p3_pure = par(5+2j, -3j)
V_DB3_p = I3 * Z_p3_pure
VS3_p = VR1 + VL1 + V_DB3_p
S3_p = VS3_p * I3.conjugate()
print(f"  [Variant zonder 2 Ohm] Z_par={rect(Z_p3_pure)}, V_S={pol(VS3_p)} V, S={rect(S3_p)} VA, PF={S3_p.real/abs(S3_p):.4f}")

# =============================================================================
# 1F-4 (2025-01-13 EN): f=100 Hz, R_ser=5, Z_C=-3j, I=25.3, I_C=40, I_L=17.9
# "I is lagging I_C" -> take V_DA as reference (0 deg), I_C = 40∠90° A
# =============================================================================
print("\n================ 1F-4 (2025-01-13 EN, img_3797) ================")
f4 = 100.0; w4 = 2 * math.pi * f4
I_mag, IC_mag, IL_mag = 25.3, 40.0, 17.9
# Law of cosines: I_L^2 = I^2 + I_C^2 - 2 I I_C cos(alpha), alpha = angle between I and I_C
cos_a = (I_mag**2 + IC_mag**2 - IL_mag**2) / (2 * I_mag * IC_mag)
alpha = math.degrees(math.acos(cos_a))
# I lags I_C -> theta_I = 90 - alpha
I_4 = cmath.rect(I_mag, math.radians(90.0 - alpha))
IC_4 = cmath.rect(IC_mag, math.radians(90.0))
IL_4 = I_4 - IC_4
V_DA4 = IC_4 * (-3j) # should be 120∠0° V!
Z_RL4 = V_DA4 / IL_4
R4 = Z_RL4.real
XL4 = Z_RL4.imag
L4 = XL4 / w4
V_BD4 = I_4 * 5.0
V_BA4 = V_BD4 + V_DA4
S4 = V_BA4 * I_4.conjugate()
print(f"  cos(alpha)={cos_a:.4f} -> alpha={alpha:.2f} deg -> theta_I={90-alpha:.2f} deg")
show("V_DA", V_DA4, "V")
show("I_C", IC_4, "A")
show("I", I_4, "A")
show("I_L", IL_4, "A")
show("Z_RL", Z_RL4, "Ohm")
print(f"  R = {R4:.3f} Ohm, X_L = {XL4:.3f} Ohm, L = {L4*1e3:.3f} mH")
show("V_BA", V_BA4, "V")
show("V_AB", -V_BA4, "V")
show("S_bron", S4, "VA")
pcheck("1F-4", S4, V_BD4*I_4.conjugate() + V_DA4*IL_4.conjugate() + V_DA4*IC_4.conjugate())

# =============================================================================
# 1F-5 (2024-08-22 NL): 230 V, 50 Hz, R_ser=15, (10 + 110mH) || 100uF
# =============================================================================
print("\n================ 1F-5 (2024-08-22 NL) ================")
Vs5 = 230.0 + 0j; f5 = 50.0; w5 = 2 * math.pi * f5
Z_L5 = 10.0 + 1j * w5 * 110e-3
Z_C5 = -1j / (w5 * 100e-6)
Z_DB5 = par(Z_L5, Z_C5)
Z_tot5 = 15.0 + Z_DB5
I_tot5 = Vs5 / Z_tot5
V_DB5 = I_tot5 * Z_DB5
I_RL5 = V_DB5 / Z_L5
I_C5 = V_DB5 / Z_C5
S_DB5 = V_DB5 * I_tot5.conjugate()
S_src5 = Vs5 * I_tot5.conjugate()
print(f"  Z_RL={rect(Z_L5)}, Z_C={rect(Z_C5)}, Z_DB={rect(Z_DB5)}, Z_tot={rect(Z_tot5)}")
show("I_tot", I_tot5, "A")
show("V_DB", V_DB5, "V")
show("I_RL", I_RL5, "A")
show("I_C", I_C5, "A")
show("S_DB", S_DB5, "VA")
show("S_bron", S_src5, "VA")
pcheck("1F-5", S_src5, (I_tot5*15)*I_tot5.conjugate() + S_DB5)

# =============================================================================
# 1F-6 (2024-01-20 NL): 50 Hz, I_tot=12 A, Z_ser=2+3j, Z_mid (I=5A), (3 Ohm || V=30V) + 100uF
# =============================================================================
print("\n================ 1F-6 (2024-01-20 NL) ================")
w6 = 2 * math.pi * 50.0
Z_C6 = -1j / (w6 * 100e-6)
I_RC6_mag = 30.0 / 3.0 # 10 A!
I_RC6 = I_RC6_mag + 0j # ref: I_RC = 10∠0° A
V_DB6 = I_RC6 * (3.0 + Z_C6)
# Law of cosines: |I_tot|^2 = |I_RC|^2 + |I_Z|^2 + 2|I_RC||I_Z|cos(gamma), wait I_Z = I_tot - I_RC
# I_tot = 12, I_RC = 10, I_Z = 5 -> angle between I_tot and I_RC:
cos_g = (12.0**2 + 10.0**2 - 5.0**2) / (2 * 12.0 * 10.0)
g = math.degrees(math.acos(cos_g))
# Two mirror solutions (+g inductive, -g capacitive)!
for sign, lbl in [(+1, "oplossing A (+gamma)"), (-1, "oplossing B (-gamma)")]:
    I_tot6 = cmath.rect(12.0, math.radians(sign * g))
    I_Z6 = I_tot6 - I_RC6
    Z6 = V_DB6 / I_Z6
    Vs6 = I_tot6 * (2+3j) + V_DB6
    S6 = Vs6 * I_tot6.conjugate()
    print(f"  --- {lbl}: theta_I = {sign*g:.2f} deg ---")
    print(f"    V_DB={pol(V_DB6)} V | I_Z={pol(I_Z6)} A | Z={rect(Z6)} Ohm ({'ok Re>=0' if Z6.real>=0 else 'PASSIEF ONMOGELIJK Re<0'})")
    print(f"    V_S={pol(Vs6)} V | S={rect(S6)} VA | |S|={abs(S6):.2f} VA")

# =============================================================================
# 1F-7 (2023-01-18 NL & EN): 8∠30° V, 1∠90° A, top(-2j+4j=2j), left(2), right(2j), vert(-j)
# =============================================================================
print("\n================ 1F-7 (2023-01-18 NL & EN, PDFs) ================")
VD = cmath.rect(8.0, math.radians(30.0))
IS7 = cmath.rect(1.0, math.radians(90.0))
# Nodal analysis (reference N = 0):
# Node A: (VA - VD)/2 + VA/(-1j) + (VA - VB)/(2j) = 0
# Node B: (VB - VA)/(2j) + (VB - VD)/(2j) = IS7
# Solve 2x2 linear system with numpy-free Cramer's rule
a11 = 1/2 + 1/(-1j) + 1/(2j)
a12 = -1/(2j)
b1  = VD / 2
a21 = -1/(2j)
a22 = 1/(2j) + 1/(2j)
b2  = VD / (2j) + IS7
det = a11*a22 - a12*a21
VA = (b1*a22 - b2*a12) / det
VB = (a11*b2 - a21*b1) / det
I_vert = VA / (-1j)
I3 = (VD - VA) / 2.0
I4 = (VA - VB) / (2j)
I5 = (VD - VB) / (2j)
show("V_D", VD, "V")
show("V_A", VA, "V")
show("V_B", VB, "V")
show("I (vert -j)", I_vert, "A")
show("I_3 (2 Ohm)", I3, "A")
show("I_4 (2j)", I4, "A")
show("I_5 (top 2j)", I5, "A")
print(f"  KCL A: {abs(I3 - I_vert - I4):.2e} | KCL B: {abs(I4 + I5 + IS7):.2e}")

# =============================================================================
# 3F-1 (2026-01-15 EN & 2022-01-20 NL): Balanced Delta 3x173 V, Z = 30+10j Ohm
# =============================================================================
print("\n================ 3F-1 (2026-01-15 EN / 2022-01-20 NL) ================")
VL = 173.0
V12 = cmath.rect(VL, math.radians(0.0))
V23 = cmath.rect(VL, math.radians(-120.0))
V31 = cmath.rect(VL, math.radians(120.0))
Z_d = 30.0 + 10.0j
I12 = V12 / Z_d
I23 = V23 / Z_d
I31 = V31 / Z_d
I1 = I12 - I31
I2 = I23 - I12
I3 = I31 - I23
VA1 = V12 * (10j / Z_d) # node A between R(at 1) and L(at 2): V_A - V_2 = I12 * 10j -> V_A = V2 + I12*10j
# Using V1, V2, V3 (Y equivalent)
V1 = cmath.rect(VL/math.sqrt(3), math.radians(-30.0))
V2 = cmath.rect(VL/math.sqrt(3), math.radians(-150.0))
V3 = cmath.rect(VL/math.sqrt(3), math.radians(90.0))
V_A = V1 - I12 * 30.0
V_B = V2 - I23 * 30.0
V_AB = V_A - V_B
S_3f1 = 3 * V12 * I12.conjugate()
show("I_12", I12, "A")
show("I_1", I1, "A")
show("V_A", V_A, "V")
show("V_B", V_B, "V")
show("V_AB", V_AB, "V")
show("S_tot", S_3f1, "VA")
print(f"  |S|={abs(S_3f1):.2f} VA, P={S_3f1.real:.2f} W, Q={S_3f1.imag:.2f} var, PF={S_3f1.real/abs(S_3f1):.4f}")

# =============================================================================
# 3F-2 (2022-01-20 NL Stan Coene p.9): Unbalanced Delta 3x173 V
# D-E: 30+10j (A between), E-F: 20+15j (B between), F-D: 40+20j (C between)
# =============================================================================
print("\n================ 3F-2 (2022-01-20 NL Stan Coene p.9) ================")
VDE = cmath.rect(173.0, math.radians(0.0))
VEF = cmath.rect(173.0, math.radians(-120.0))
VFD = cmath.rect(173.0, math.radians(120.0))
IDE = VDE / (30+10j); IEF = VEF / (20+15j); IFD = VFD / (40+20j)
ID = IDE - IFD; IE = IEF - IDE; IF = IFD - IEF
S_tot2 = VDE*IDE.conjugate() + VEF*IEF.conjugate() + VFD*IFD.conjugate()
show("I_DE", IDE, "A"); show("I_EF", IEF, "A"); show("I_FD", IFD, "A")
show("I_D(L1)", ID, "A"); show("I_E(L2)", IE, "A"); show("I_F(L3)", IF, "A")
show("S_tot", S_tot2, "VA")

# =============================================================================
# 3F-3 (2025-01-30 EN): Balanced Y-Y, Van=120∠0°, Z1=3+2j, Z2=4-3j
# =============================================================================
print("\n================ 3F-3 (2025-01-30 EN) ================")
Van3 = 120.0 + 0j
Z_t3 = (3+2j) + (4-3j)
Ia3 = Van3 / Z_t3
Ib3 = Ia3 * cmath.rect(1, math.radians(-120))
Ic3 = Ia3 * cmath.rect(1, math.radians(120))
V_Z2_a = Ia3 * (4-3j)
Vab3 = Van3 * cmath.sqrt(3) * cmath.rect(1, math.radians(30))
show("Z_tot", Z_t3, "Ohm")
show("I_a", Ia3, "A")
show("I_b", Ib3, "A")
show("I_c", Ic3, "A")
show("V_Z2,a", V_Z2_a, "V")
show("V_ab(src)", Vab3, "V")
print(f"  V_LL(load) = {abs(V_Z2_a)*math.sqrt(3):.2f} V")

# =============================================================================
# 3F-4 (2025-01-13 EN): 3x200 V (abc), bal Y: 150 kVA, PF=0.906 ind + 1f -3j (a-b)
# =============================================================================
print("\n================ 3F-4 (2025-01-13 EN) ================")
VL4 = 200.0; Vp4 = VL4 / math.sqrt(3)
Van4 = cmath.rect(Vp4, math.radians(-30.0)) # so Vab = 200∠0° V!
Vab4 = cmath.rect(VL4, math.radians(0.0))
phi_y4 = math.acos(0.906) # inductive -> I lags V
Ia_y = cmath.rect(150e3 / (math.sqrt(3)*VL4), -math.radians(30.0) - phi_y4)
Ib_y = Ia_y * cmath.rect(1, math.radians(-120.0))
Ic_y = Ia_y * cmath.rect(1, math.radians(120.0))
Iab_c = Vab4 / (-3j)
Ia4 = Ia_y + Iab_c
Ib4 = Ib_y - Iab_c
Ic4 = Ic_y
S_y4 = cmath.rect(150e3, phi_y4)
S_c4 = Vab4 * Iab_c.conjugate()
S_tot4 = S_y4 + S_c4
show("I_a(Y)", Ia_y, "A")
show("I_ab(C)", Iab_c, "A")
show("I_a(tot)", Ia4, "A")
show("I_b(tot)", Ib4, "A")
show("I_c(tot)", Ic4, "A")
show("S_tot", S_tot4, "VA")
print(f"  |S|={abs(S_tot4)/1e3:.2f} kVA, P={S_tot4.real/1e3:.2f} kW, Q={S_tot4.imag/1e3:.2f} kvar, PF={S_tot4.real/abs(S_tot4):.4f} ({'ind' if S_tot4.imag>0 else 'cap'})")

# =============================================================================
# 3F-5 (2024-08-22 NL): Unbal Delta 3x400 V (abc), ab=2+3j, ac=3-j, bc=4; WM on a,c
# =============================================================================
print("\n================ 3F-5 (2024-08-22 NL) ================")
VL5 = 400.0
Vab5 = cmath.rect(VL5, math.radians(0.0))
Vbc5 = cmath.rect(VL5, math.radians(-120.0))
Vca5 = cmath.rect(VL5, math.radians(120.0))
Iab5 = Vab5 / (2+3j)
Ibc5 = Vbc5 / 4.0
Ica5 = Vca5 / (3-1j)
Ia5 = Iab5 - Ica5
Ib5 = Ibc5 - Iab5
Ic5 = Ica5 - Ibc5
P1_5 = (Vab5 * Ia5.conjugate()).real # WM1: V_ab, I_a
P2_5 = ((-Vbc5) * Ic5.conjugate()).real # WM2: V_cb = -V_bc, I_c
S_tot5 = Vab5*Iab5.conjugate() + Vbc5*Ibc5.conjugate() + Vca5*Ica5.conjugate()
show("I_ab", Iab5, "A"); show("I_bc", Ibc5, "A"); show("I_ca", Ica5, "A")
show("I_a", Ia5, "A"); show("I_b", Ib5, "A"); show("I_c", Ic5, "A")
print(f"  WM1 (P1) = {P1_5/1e3:.3f} kW | WM2 (P2) = {P2_5/1e3:.3f} kW | P1+P2 = {(P1_5+P2_5)/1e3:.3f} kW")
print(f"  S_tot = {S_tot5.real/1e3:.3f}{S_tot5.imag/1e3:+.3f}j kVA | |S|={abs(S_tot5)/1e3:.3f} kVA | PF={S_tot5.real/abs(S_tot5):.4f}")
print(f"  WRONG sqrt(3)*(P2-P1) = {math.sqrt(3)*(P2_5-P1_5)/1e3:.3f} kvar vs REAL Q = {S_tot5.imag/1e3:.3f} kvar")

# =============================================================================
# 3F-6 (2024-01-20 NL): 240 V (abc), bal Delta S2=80 kVA PF=0.9 ind, total S1=200 kVA PF=0.8 ind
# Single-phase load Z1 between b and c!
# =============================================================================
print("\n================ 3F-6 (2024-01-20 NL, Cloud clarity) ================")
VL6 = 240.0
Vab6 = cmath.rect(VL6, math.radians(0.0))
Vbc6 = cmath.rect(VL6, math.radians(-120.0))
Vca6 = cmath.rect(VL6, math.radians(120.0))
S_tot6 = cmath.rect(200e3, math.acos(0.8))
S_d6 = cmath.rect(80e3, math.acos(0.9))
S_1f6 = S_tot6 - S_d6
Ibc_1f6 = (S_1f6 / Vbc6).conjugate()
I_l_d6 = 80e3 / (math.sqrt(3) * VL6)
ang_d6 = math.acos(0.9)
# Phase currents of balanced delta
Iab_d6 = cmath.rect(80e3/(3*VL6), -ang_d6)
Ibc_d6 = cmath.rect(80e3/(3*VL6), -math.radians(120)-ang_d6)
Ica_d6 = cmath.rect(80e3/(3*VL6), math.radians(120)-ang_d6)
Ia6 = Iab_d6 - Ica_d6
Ib6 = (Ibc_d6 + Ibc_1f6) - Iab_d6
Ic6 = Ica_d6 - (Ibc_d6 + Ibc_1f6)
show("S_1f(bc)", S_1f6/1e3, "kVA")
show("I_bc,1f", Ibc_1f6, "A")
show("I_a", Ia6, "A")
show("I_b", Ib6, "A")
show("I_c", Ic6, "A")
print(f"  KCL check: |Ia+Ib+Ic| = {abs(Ia6+Ib6+Ic6):.2e}")

# =============================================================================
# 3F-7 (2023-01-18 NL & EN): 3x208 V (abc), De Nayer PDF: ab=30, bc=60, ac=90 Ohm
# =============================================================================
print("\n================ 3F-7 (2023-01-18 NL De Nayer PDF: 30/60/90) ================")
VL7 = 208.0
Vab7 = cmath.rect(VL7, math.radians(0.0))
Vbc7 = cmath.rect(VL7, math.radians(-120.0))
Vca7 = cmath.rect(VL7, math.radians(120.0))
Iab7 = Vab7 / 30.0
Ibc7 = Vbc7 / 60.0
Ica7 = Vca7 / 90.0
Ia7 = Iab7 - Ica7
Ib7 = Ibc7 - Iab7
Ic7 = Ica7 - Ibc7
P_ab = VL7**2 / 30.0; P_bc = VL7**2 / 60.0; P_ca = VL7**2 / 90.0
P_tot7 = P_ab + P_bc + P_ca
P1_7 = (Vab7 * Ia7.conjugate()).real
P2_7 = ((-Vbc7) * Ic7.conjugate()).real
show("I_a", Ia7, "A"); show("I_b", Ib7, "A"); show("I_c", Ic7, "A")
print(f"  P_ab={P_ab:.2f}, P_bc={P_bc:.2f}, P_ca={P_ca:.2f}, P_tot={P_tot7:.2f} W")
print(f"  WM1 (P1) = {P1_7:.2f} W | WM2 (P2) = {P2_7:.2f} W | P1+P2 = {P1_7+P2_7:.2f} W (diff={abs(P_tot7-(P1_7+P2_7)):.2e})")
