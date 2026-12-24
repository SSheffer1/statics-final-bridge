---
title: "Design and Structural Analysis of a Cantilever Truss Bridge"
subtitle: "ENR 251 Final Paper — Steve Sheffer, Prince Tuyisingize, Kendil Bain — December 2026"
---

# Abstract

Cantilever truss bridges carry load by balancing arms that reach out past their supports, so the members near a support can switch between tension and compression as traffic crosses. Our team built a model cantilever truss bridge, inspired by Scotland's Forth Bridge, and set out to predict and measure the axial forces in four of its members while a five-mass "train" moved across it. We modeled one side of the bridge as a two-dimensional pin-jointed truss, used the method of sections to write equilibrium equations for each instrumented member, and solved them in Octave as influence lines. Superposing the five moving masses gave a predicted force-versus-time curve for each sensor. Two experimental runs, recorded at 20 Hz with force sensors in PASCO Capstone, were zeroed and compared with the predictions. The main-span bottom chord (JK) matched theory within 9 %, and the diagonal near the support (MU) within 16 %. The top member of the end section (TU) carried about 41 % less force than predicted and the bottom chord beside it (MN) about 22 % more, which points to load sharing through the three-dimensional bracing that the planar model leaves out.

# Introduction

A cantilever bridge is built from arms that project beyond their supports and are balanced about them. The most famous example is the Forth Bridge in Scotland (Figure 1), opened in 1890 and now a UNESCO World Heritage Site [3]. Its three double-cantilever towers carry the railway on steel trusses whose members are either pulled (tension) or pushed (compression) as trains pass. Because the arms are balanced over the supports, members near a support can change sign depending on where the load is, which makes this structure a good test of static equilibrium.

![Figure 1. The Forth Bridge, Scotland, the design inspiration for our model. Each tower is a balanced double cantilever. [TODO: add photo credit]](../figures/paper/fig1_forth_bridge.png){width=60%}

Our model (Figure 2) was assembled from a modular plastic truss kit. It has two parallel trusses joined by cross-bracing, a long middle span, and a tall tower over each support with a short cantilever arm beyond it.

![Figure 2. The finished model bridge. The two parallel side trusses are joined by cross-bracing, and the tall towers sit over the two supports.](../figures/paper/fig2_model_photo.png){width=70%}

The goals of the project were to:

1\. Model one side truss of the bridge as a planar truss and predict the axial force in four instrumented members using the method of sections.

2\. Use Octave to turn those equilibrium equations into influence lines and predict how each member force changes as a five-mass train crosses the bridge.

3\. Measure those forces with force sensors during two runs and compare the results with the predictions.

In summary, the predictions matched the shape and sign of every measured force history. The main-span bottom chord, the most heavily loaded member, peaked at 17.9–18.1 N against a predicted 19.6 N. The members in the cantilever end section matched in sign and timing, but their magnitudes differed by 8–41 %, mostly because the real bridge is three-dimensional and its joints are not true pins.

# Methods and Materials

## Bridge model and sensor layout

Figure 3 shows the two-dimensional model of one side truss used in the analysis. The bottom chord has 14 panels of width $a = 0.18$ m, labeled A through O, for a total length of 2.52 m. The bridge rests on supports at nodes C and M. The tower over M rises to node T, 0.36 m above the deck, and the cantilever arm continues past M to the free end at O. Table 1 lists the measured dimensions.

![Figure 3. Two-dimensional model of one side truss with the four force sensors (S1–S4). Supports are at C and M. The train of five masses enters at the free end O and moves to the left. Main-span diagonals are drawn schematically.](../figures/paper/draft/fig3_model.png)

| Quantity | Symbol | Value |
|---|---|---|
| Panel width | $a$ | 0.18 m |
| Bridge length (14 panels) | $L$ | 2.52 m |
| Support locations | C, M | 0.36 m, 2.16 m from A |
| Main-span truss height | $h$ | 0.18 m |
| Height of node T (above M) | $y_T$ | 0.36 m |
| Height of node U (above N) | $y_U$ | 0.25 m |
| Length of TU (measured) | — | 21.1 cm |
| Length of UM (measured) | — | 30.1 cm |
| Mass of each train car | $m$ | 0.500 kg |
| Load carried by one truss | $P = mg/2$ | 2.45 N |

: Table 1. Measured dimensions and loads.

Four force sensors were installed in line with members of the right-hand side truss:

**Sensor 1 (S1)** in JK, the bottom chord of the main span.

**Sensor 2 (S2)** in TU, the sloping top member of the cantilever arm.

**Sensor 3 (S3)** in MU, the diagonal running up from the support at M.

**Sensor 4 (S4)** in MN, the bottom chord of the cantilever arm.

## Experimental procedure

The "train" was five 0.500 kg masses spaced one panel (0.18 m) apart. The masses were centered between the two side trusses so that each truss carried half of every mass, $P = (0.500)(9.81)/2 = 2.45$ N. The train started at the free end O and was moved one node to the left every 5 seconds until all five masses had crossed the bridge, about 160 seconds per run.

The four sensors were read by PASCO Capstone [4] at 20 samples per second. Two runs were recorded on December 10. Before any mass was placed, each sensor was recorded unloaded for a few seconds. **[TODO: describe how the masses were placed and whether the sensors were zeroed in Capstone before each run.]**

## Data processing

Each sensor showed a nonzero reading with the bridge unloaded, from the bridge's own weight and from preload in the joints (for example, S1 read −9.3 N). To isolate the effect of the train, the median of the first 2 seconds of each run was subtracted from that sensor's readings. The sensors also report compression as positive, the opposite of the convention used in the analysis, so every reading was multiplied by −1 to make tension positive. Finally, a 1-second moving average was applied to remove sample-to-sample noise before peak values were read off.

# Theoretical Analysis

## Assumptions

The analysis treats one side truss as a planar truss with pin joints, so every member is a two-force member that carries only axial force. Loads are applied at the bottom-chord nodes, the two trusses share every mass equally, and the bridge's self-weight is ignored (its effect was removed from the data by zeroing). The supports at C and M are treated as a pin and a roller.

## Support reactions

With a single downward load of 1 N at a distance $x$ from node A, taking moments about the support at C gives the reaction at M:

$$\sum M_C = 0: \quad R_M (x_M - x_C) - 1\,(x - x_C) = 0 \quad\Rightarrow\quad R_M = \frac{x - x_C}{x_M - x_C}$$

with $x_C = 2a = 0.36$ m and $x_M = 12a = 2.16$ m. When the load is on the cantilever arm ($x > x_M$), $R_M$ is greater than 1 and the reaction at C is downward, which is how the arm stays balanced.

## Sensor 1: bottom chord JK

A vertical section through panel JK cuts the top chord, one diagonal, and JK. Taking moments about the joint where the other two cut members meet, at $x = 9a$, eliminates them and leaves only JK, whose moment arm is the truss height $h$. Using the part of the bridge to the right of the cut:

$$F_{JK} = \frac{R_M\,(x_M - 9a) - \max(x - 9a,\ 0)}{h}$$

The second term only appears when the load is to the right of the cut. JK is in tension when the train is in the middle span and in compression when the train is on the cantilever arm.

## Sensors 2–4: section through TU, MU and MN

A section just to the right of the tower cuts TU, MU and MN (Figure 4). The free body to the right of the cut contains nodes U, N and O and no supports, so only loads on the arm (between M and O) put force into these three members.

![Figure 4. Free-body diagram of the cantilever arm, cut through members TU, MU and MN. Unknown member forces are drawn as tension, pointing away from the free body. The loads shown are the worst case, with a mass at both N and O.](../figures/paper/fig4_section_fbd.png){width=70%}

The member forces act along unit vectors pointing from U toward T and from U toward M:

$$\hat{e}_{UT} = \frac{(-0.18,\ 0.11)}{0.211}, \qquad \hat{e}_{UM} = \frac{(-0.18,\ -0.25)}{0.308}, \qquad \hat{e}_{NM} = (-1,\ 0)$$

For a mass $P$ at the free end O, equilibrium of the free body gives:

$$\sum F_x = 0: \quad -\tfrac{0.18}{0.211}F_{UT} - \tfrac{0.18}{0.308}F_{UM} - F_{NM} = 0$$

$$\sum F_y = 0: \quad \tfrac{0.11}{0.211}F_{UT} - \tfrac{0.25}{0.308}F_{UM} - P = 0$$

$$\sum M_U = 0: \quad -P\,(0.18) - F_{NM}\,(0.25) = 0$$

The moment equation is taken about U because two of the three unknowns pass through U, so it gives $F_{NM}$ directly:

$$F_{NM} = -\frac{0.18}{0.25}P = -1.76 \text{ N (compression)}$$

Substituting into the force equations and solving gives $F_{UT} = 2.87$ N (tension) and $F_{UM} = -1.18$ N (compression).

Our first hand calculation used 22 and 30 for the hypotenuses of the TU and UM triangles and got $F_{UT} = 3.06$ N and $F_{UM} = -1.17$ N. Checking that each unit vector has length 1 showed the error. With legs of 18 and 11, $\sqrt{18^2 + 11^2} = 21.1$, not 22, and with 18 and 25 the hypotenuse is 30.8. The 21.1 value matches the measured length of TU.

The largest forces in these members happen when masses sit at both N and O. A load at N has no moment about U, so $F_{NM}$ stays at −1.77 N, while $F_{UT}$ rises to 4.31 N and $F_{UM}$ to −3.27 N.

## Octave implementation

The analysis was coded in Octave so that it could be repeated for every position of the train. The script works in four steps:

1\. **Geometry.** The panel width, node coordinates and truss height from Table 1 are entered once, and the unit vectors for TU, MU and MN are computed from the coordinates of T, U, M and N. This avoids errors from measured or rounded hypotenuses.

2\. **Influence lines.** A 1 N load is placed at each bottom-chord node in turn. For each position, the script finds $R_M$ and $F_{JK}$ from the equations above. For the three end-section members, the three equilibrium equations are written as a matrix equation $\mathbf{A}\,\mathbf{F} = \mathbf{b}$: each column of $\mathbf{A}$ holds the components and moment arm of one unit vector, and $\mathbf{b}$ holds the load's force and moment. The script then solves it with `F = A\b`. The resulting force per newton of load at each position is the member's influence line (Figure 5).

3\. **Moving train.** The train is moved from right to left at a steady speed over 165 s. At each time step, the force in each member is the sum of $P$ times the influence-line value at each mass's position. This is superposition, which is valid because the truss is linear and elastic.

4\. **Output.** The script plots each member's force against time and prints the largest tension and compression for each sensor.

![Figure 5. Influence lines for the four sensor members: the force in each member caused by a 1 N load at each position along the deck. Positive values are tension.](../figures/paper/draft/fig5_influence_lines.png)

The influence lines show why the cantilever behaves the way it does. JK goes into compression when the load is on either cantilever arm and into tension when it is in the main span. TU, MU and MN only carry force when the load is on the arm between M and O.

**[TODO: insert the final Octave code with line numbers, or refer to Appendix A.]**

# Results

Figure 6 compares the predicted and measured force histories, and Table 2 compares their peak values. The percent deviation is

$$\%\,\text{Deviation} = \frac{F_\text{exp} - F_\text{theory}}{|F_\text{theory}|} \times 100$$

![Figure 6. Predicted (black) and measured member forces as the train crosses the bridge. Measured forces are zeroed, sign-flipped so tension is positive, and smoothed with a 1-second moving average. Both runs are aligned at the moment the first mass was placed.](../figures/paper/draft/fig6_theory_vs_experiment.png)

| Member | Theory (N) | Run 1 (N) | Dev. | Run 2 (N) | Dev. |
|---|---:|---:|---:|---:|---:|
| JK, peak tension | 19.62 | 17.87 | −8.9 % | 18.06 | −8.0 % |
| JK, peak compression | −5.15 | −5.11 | −0.8 % | −5.44 | +5.6 % |
| TU, peak tension | 4.31 | 2.54 | −41.1 % | 2.56 | −40.6 % |
| MU, peak compression | −3.27 | −2.75 | −16.0 % | −3.00 | −8.4 % |
| MN, peak compression | −1.77 | −2.19 | +24.0 % | −2.14 | +21.2 % |

: Table 2. Predicted and measured peak member forces. For compression, a positive deviation means the measured force was larger in magnitude than predicted.

# Discussion

## Findings and error analysis

Every measured force history has the same sign and shape as the prediction (Figure 6). JK goes into compression first, while the train is on the cantilever arm, then into strong tension as the train crosses the middle span, then back to zero, exactly as its influence line predicts. TU, MU and MN only respond while masses are on the arm and drop back to zero once the train has passed M. This confirms both the analysis and the sensor sign convention.

The main-span bottom chord JK, which carries by far the largest force, matched theory within 9 % in tension and 6 % in compression, and the two runs agree with each other within about 1 %. The diagonal MU was within 8–16 %.

The end-section members disagree more. TU carried about 41 % less than predicted and MN about 22 % more. Because these two errors have opposite signs, they are not explained by one mis-scaled load: the real bridge is routing the load differently than the planar model assumes. The most likely cause is the cross-bracing and the top members that connect the two side trusses. In the real bridge, part of the load at the end of the arm can travel through the bracing and the other truss instead of through TU. The plastic connectors also resist rotation, so the joints are partly rigid rather than pins, and members like MN can carry some bending that the sensors read as axial force.

The measured curves rise and fall in steps and finish sooner than the theory because the masses were moved by hand once every 5 seconds, while the model moves the train at a constant speed. This changes when the peaks happen, not how large they are.

An earlier version of our results, shown on our poster, compared the raw sensor extremes without zeroing them. For S1 that reported −27.9 N, but 9.3 N of it was already present before any mass was placed. Subtracting the unloaded reading was essential for a fair comparison.

## Limitations

**Planar model.** The analysis reduces a three-dimensional bridge to one 2D truss and assumes the two trusses share each load equally. The large TU and MN errors suggest this is the biggest source of error.

**Pin joints.** Real kit connectors are stiff, so the members also carry some bending.

**Load placement.** The masses rest on the deck and may not sit exactly over the nodes or exactly midway between the trusses.

**Sensors.** The sensors were not recalibrated, their unloaded readings drifted slightly during each run, and each sensor adds its own stiffness to the member it is in.

**Geometry.** The main-span height $h$ was taken from our sketch measurements. $F_{JK}$ is inversely proportional to $h$, so a 1 cm error in $h$ changes it by about 5.5 %.

**Few runs.** Only two runs were recorded, which is enough to show that the results repeat but not enough for a statistical uncertainty.

# Reflection

1\. **Check every unit vector.** Our first hand calculation used a hypotenuse of 22 where the geometry gives 21.1, which made $F_{UT}$ about 4 % too high. A quick check that $\cos^2\theta + \sin^2\theta = 1$, or better, computing unit vectors from coordinates as the code does, would have caught it. This applies to any vector problem in statics or dynamics.

2\. **Influence lines turn a moving load into a lookup.** Once we had each member's force for a 1 N load at every position, finding the force for any arrangement of masses was just multiplication and addition. This is how real bridges are checked for traffic loads, and it will come up again in structural analysis.

3\. **Know what the sensor is actually measuring.** Our raw data had a built-in offset and the opposite sign convention from our analysis. Before zeroing and flipping the signs, the comparison looked wrong even though the physics was right. In any experiment, it pays to record an unloaded baseline and check the sign convention before comparing with theory.

4\. **A model is only as good as its assumptions.** The members that matched best were the ones where the 2D pin-jointed model is most realistic. The members near the free end, where bracing and joint stiffness matter most, matched worst. Knowing which assumption breaks first tells you where to look when theory and experiment disagree.

# References

[1] R. C. Hibbeler, *Engineering Mechanics: Statics*, 14th ed. Hoboken, NJ: Pearson, 2016.

[2] R. C. Hibbeler, *Structural Analysis*, 10th ed. Hoboken, NJ: Pearson, 2018. (Chapter 6, Influence Lines for Statically Determinate Structures.)

[3] UNESCO World Heritage Centre, "The Forth Bridge." [Online]. Available: https://whc.unesco.org/en/list/1485

[4] PASCO Scientific, "PASCO Capstone Software." [Online]. Available: https://www.pasco.com/products/software/capstone

# Appendix A: Octave Code

**[TODO: insert the final, line-numbered Octave script here.]**
