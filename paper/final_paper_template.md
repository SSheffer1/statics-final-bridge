# Abstract

A cantilever truss bridge balances arms that reach out past its supports, so the force in a member can switch between tension and compression depending on where the load is. We know from statics that every member of a pin-jointed truss carries only axial force, and that the method of sections can find that force from equilibrium. Our group built a model cantilever truss bridge, inspired by Scotland's Forth Bridge, and wanted to know how the force in four instrumented members changes as a "train" of five 500 g masses crosses it, and how well a planar truss model predicts the measured forces. We modeled one side truss in two dimensions, wrote equilibrium equations for each instrumented member, and used Octave to compute influence lines: the force in a member caused by a 1 N load at each position along the deck. Superposing the five masses on those influence lines gave a predicted force-versus-time curve for each sensor, which we compared with two experimental runs recorded with force sensors in PASCO Capstone. The main-span bottom chord matched theory within 9 %, and the support diagonal within 16 %. The members at the end of the cantilever arm matched in sign and timing but differed by 22–41 % in magnitude, which points to load sharing through the three-dimensional bracing that the planar model leaves out.

# Support Materials

![Figure 1: The Forth Bridge, Scotland, the design inspiration for our model. Each tower is a balanced double cantilever. [TODO: add photo credit]](../figures/paper/fig1_forth_bridge.png){width=50%}

![Figure 2: The finished model bridge. The two parallel side trusses are joined by cross-bracing, and the tall towers sit over the two supports.](../figures/paper/fig2_model_photo.png){width=60%}

![Figure 3: Two-dimensional model of one side truss with the four force sensors (S1–S4). Supports are at C and M. The train of five masses enters at the free end O and moves to the left. Main-span diagonals are drawn schematically.](../figures/paper/draft/fig3_model.png)

![Figure 4: Free-body diagram of the cantilever arm, cut through members TU, MU and MN. Unknown member forces are drawn as tension, pointing away from the free body. The loads shown are the worst case, with a mass at both N and O.](../figures/paper/fig4_section_fbd.png){width=60%}

**[TODO: insert a screenshot of the final Octave script here, with line numbers showing.]**

::: {custom-style="Captions"}
Figure 5: Octave script that builds the influence lines for the four sensor members and superposes the moving train on them. [TODO: update this caption once the final script is in.]
:::

![Figure 6: Influence lines for the four sensor members: the force in each member caused by a 1 N load at each position along the deck. Positive values are tension.](../figures/paper/draft/fig5_influence_lines.png){width=85%}

![Figure 7: Predicted (black) and measured member forces as the train crosses the bridge. Measured forces are zeroed, sign-flipped so tension is positive, and smoothed with a 1-second moving average. Both runs are aligned at the moment the first mass was placed.](../figures/paper/draft/fig6_theory_vs_experiment.png){width=85%}

# Discussion

**Goals and Given Information:** A cantilever bridge is built from arms that project beyond their supports and are balanced about them. The best-known example is the Forth Bridge in Scotland (Figure 1), opened in 1890 and now a UNESCO World Heritage Site [3]. Its three double-cantilever towers carry the railway on steel trusses whose members are pulled (tension) or pushed (compression) as trains pass. Our model (Figure 2) was assembled from a modular plastic truss kit. It has two parallel side trusses joined by cross-bracing, a long middle span, and a tall tower over each support with a short cantilever arm beyond it. The goals of the project were to:

1\. Model one side truss as a planar truss and predict the axial force in four instrumented members using the method of sections.

2\. Use Octave to turn those equilibrium equations into influence lines and predict how each member force changes as a five-mass train crosses the bridge.

3\. Measure those forces during two runs and compare the results with the predictions.

Figure 3 shows the two-dimensional model used in the analysis. The bottom chord has 14 panels of width $a = 0.18$ m, labeled A through O. The bridge rests on supports at nodes C and M, the tower over M rises to node T, and the cantilever arm continues past M to the free end at O. Table 1 lists the inputs. The geometry and the mass of each car are constants; the position of the train is the input that changes.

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

: Table 1: Measured dimensions and loads.

Four force sensors were installed in line with members of the right-hand side truss: **S1** in JK, the bottom chord of the main span; **S2** in TU, the sloping top member of the cantilever arm; **S3** in MU, the diagonal running up from the support at M; and **S4** in MN, the bottom chord of the cantilever arm.

The "train" was five 0.500 kg masses spaced one panel (0.18 m) apart and centered between the two side trusses, so each truss carried half of every mass, $P = (0.500)(9.81)/2 = 2.45$ N. The train started at the free end O and was moved one node to the left every 5 seconds until all five masses had crossed, about 160 seconds per run. The sensors were read by PASCO Capstone [4] at 20 samples per second, and two runs were recorded on December 10. **[TODO: describe how the masses were placed and whether the sensors were zeroed in Capstone before each run.]**

**Process:** We first did the statics by hand for one load case, then used Octave to repeat it for every position of the train.

1\. *Assumptions.* One side truss is treated as a planar truss with pin joints, so every member is a two-force member that carries only axial force. Loads act at the bottom-chord nodes, the two trusses share every mass equally, and the supports at C and M are a pin and a roller. The bridge's self-weight is ignored because its effect is removed from the data by zeroing.

2\. *Support reaction.* For a single downward 1 N load at a distance $x$ from node A, moments about the support at C give the reaction at M:

$$\sum M_C = 0: \quad R_M (x_M - x_C) - 1\,(x - x_C) = 0 \quad\Rightarrow\quad R_M = \frac{x - x_C}{x_M - x_C}$$

with $x_C = 2a = 0.36$ m and $x_M = 12a = 2.16$ m. When the load is on the cantilever arm ($x > x_M$), $R_M$ is greater than 1 and the reaction at C pulls down, which is how the arm stays balanced.

3\. *Sensor 1, bottom chord JK.* A vertical section through panel JK cuts the top chord, one diagonal and JK. Taking moments about the joint where the other two cut members meet, at $x = 9a$, eliminates them and leaves only JK, whose moment arm is the truss height $h$. Using the part of the bridge to the right of the cut:

$$F_{JK} = \frac{R_M\,(x_M - 9a) - \max(x - 9a,\ 0)}{h}$$

The second term only appears when the load is to the right of the cut. JK is in tension when the load is in the middle span and in compression when it is on the cantilever arm.

4\. *Sensors 2–4, section through TU, MU and MN.* A section just to the right of the tower cuts TU, MU and MN (Figure 4). The free body to the right of the cut contains nodes U, N and O and no supports, so only loads on the arm put force into these members. The member forces act along unit vectors from U toward T, from U toward M, and from N toward M:

$$\hat{e}_{UT} = \frac{(-0.18,\ 0.11)}{0.211}, \qquad \hat{e}_{UM} = \frac{(-0.18,\ -0.25)}{0.308}, \qquad \hat{e}_{NM} = (-1,\ 0)$$

For a mass $P$ at the free end O, equilibrium of the free body gives:

$$\sum F_x = 0: \quad -\tfrac{0.18}{0.211}F_{UT} - \tfrac{0.18}{0.308}F_{UM} - F_{NM} = 0$$

$$\sum F_y = 0: \quad \tfrac{0.11}{0.211}F_{UT} - \tfrac{0.25}{0.308}F_{UM} - P = 0$$

$$\sum M_U = 0: \quad -P\,(0.18) - F_{NM}\,(0.25) = 0$$

The moment equation is taken about U because two of the three unknowns pass through U, so it gives $F_{NM} = -\frac{0.18}{0.25}P = -1.76$ N (compression) directly. Substituting into the force equations gives $F_{UT} = 2.87$ N (tension) and $F_{UM} = -1.18$ N (compression). Our first hand calculation used 22 and 30 for the hypotenuses and got $F_{UT} = 3.06$ N. Checking that each unit vector has length 1 showed the error: $\sqrt{18^2 + 11^2} = 21.1$, not 22, which matches the measured length of TU. The largest forces in these members happen with masses at both N and O: $F_{UT} = 4.31$ N, $F_{UM} = -3.27$ N, $F_{NM} = -1.77$ N.

5\. *Octave: geometry.* The panel width, node coordinates and truss height from Table 1 are entered once, and the unit vectors for TU, MU and MN are computed from the coordinates of T, U, M and N, so no rounded hypotenuse is ever typed in.

6\. *Octave: influence lines.* An influence line is a graph of the force in one member caused by a 1 N load, plotted against where that load sits on the deck. The script places a 1 N load at each bottom-chord position in turn. For each position it finds $R_M$ and $F_{JK}$ from steps 2 and 3. For the three end-section members it writes the three equilibrium equations of step 4 as a matrix equation $\mathbf{A}\,\mathbf{F} = \mathbf{b}$, where each column of $\mathbf{A}$ holds the components and moment arm of one unit vector and $\mathbf{b}$ holds the load's force and moment, and solves it with `F = A\b`. Figure 6 shows the result. JK goes into compression when the load is on either cantilever arm and into tension in the main span, while TU, MU and MN only carry force when the load is between M and O.

7\. *Octave: moving train.* The train is moved from right to left at a steady speed over 165 s. At each time step, the force in each member is the sum of $P$ times the influence-line value at each mass's position. This is superposition, which is valid because the truss is linear and elastic. The script then plots each member's force against time (Figure 7) and reports the largest tension and compression for each sensor.

8\. *Experimental data.* Each sensor read a nonzero value with the bridge unloaded, from the bridge's own weight and preload in the joints (S1 read −9.3 N). The median of the first 2 seconds of each run was subtracted from that sensor's readings. The sensors report compression as positive, the opposite of our convention, so every reading was multiplied by −1. A 1-second moving average removed sample-to-sample noise before the peaks were read off.

**Results:** Figure 7 compares the predicted and measured force histories, and Table 2 compares their peak values, with

$$\%\,\text{Deviation} = \frac{F_\text{exp} - F_\text{theory}}{|F_\text{theory}|} \times 100$$

| Member | Theory (N) | Run 1 (N) | Dev. | Run 2 (N) | Dev. |
|---|---:|---:|---:|---:|---:|
| JK, peak tension | 19.62 | 17.87 | −8.9 % | 18.06 | −8.0 % |
| JK, peak compression | −5.15 | −5.11 | −0.8 % | −5.44 | +5.6 % |
| TU, peak tension | 4.31 | 2.54 | −41.1 % | 2.56 | −40.6 % |
| MU, peak compression | −3.27 | −2.75 | −16.0 % | −3.00 | −8.4 % |
| MN, peak compression | −1.77 | −2.19 | +24.0 % | −2.14 | +21.2 % |

: Table 2: Predicted and measured peak member forces. For compression, a positive deviation means the measured force was larger in magnitude than predicted.

Every measured force history has the same sign and shape as the prediction. JK goes into compression while the train is on the cantilever arm, into strong tension as it crosses the middle span, then back to zero, exactly as its influence line predicts. TU, MU and MN only respond while masses are on the arm. JK, the most heavily loaded member, matched theory within 9 % in tension and 6 % in compression, and the two runs agree within about 1 %. MU was within 8–16 %.

The end-section members disagree more: TU carried about 41 % less than predicted and MN about 22 % more. Because these errors have opposite signs, they are not explained by one mis-scaled load; the real bridge routes the load differently than the planar model assumes. Part of the load at the end of the arm can travel through the cross-bracing and the other truss instead of through TU, and the plastic connectors resist rotation, so members like MN carry some bending that the sensors read as axial force. The measured curves rise in steps and finish sooner than the theory because the masses were moved by hand every 5 seconds while the model moves at a constant speed; this shifts when the peaks happen, not how large they are. An earlier version of our results, on our poster, compared raw sensor extremes without zeroing; for S1 that reported −27.9 N, but 9.3 N of it was present before any mass was placed.

The main limitations are: the 2D model with equal load sharing between trusses (the likely cause of the TU and MN errors); stiff connectors instead of true pins; masses that may not sit exactly over the nodes or midway between trusses; sensors that were not recalibrated and drifted slightly; the truss height $h$, which came from our sketch measurements ($F_{JK}$ is inversely proportional to $h$, so a 1 cm error changes it by about 5.5 %); and only two runs, which shows repeatability but is not enough for a statistical uncertainty.

# Reflection

1\. **Check every unit vector.** Our first hand calculation used a hypotenuse of 22 where the geometry gives 21.1, which made $F_{UT}$ about 4 % too high. Checking that each unit vector has length 1, or computing unit vectors from coordinates as the code does, would have caught it. This applies to any vector problem in statics or dynamics.

2\. **Influence lines turn a moving load into a lookup.** Once we had each member's force for a 1 N load at every position, finding the force for any arrangement of masses was just multiplication and addition. This is how real bridges are checked for traffic loads, and it will come up again in structural analysis.

3\. **Know what the sensor is actually measuring.** Our raw data had a built-in offset and the opposite sign convention from our analysis. Before zeroing and flipping the signs, the comparison looked wrong even though the physics was right. In any experiment it pays to record an unloaded baseline and check the sign convention before comparing with theory.

4\. **A model is only as good as its assumptions.** The members that matched best were the ones where the 2D pin-jointed model is most realistic, and the members near the free end, where bracing and joint stiffness matter most, matched worst. Knowing which assumption breaks first tells you where to look when theory and experiment disagree.

# References

[1] R. C. Hibbeler, *Engineering Mechanics: Statics*, 14th ed. Hoboken, NJ: Pearson, 2016.

[2] R. C. Hibbeler, *Structural Analysis*, 10th ed. Hoboken, NJ: Pearson, 2018. (Chapter 6, Influence Lines for Statically Determinate Structures.)

[3] UNESCO World Heritage Centre, "The Forth Bridge." [Online]. Available: https://whc.unesco.org/en/list/1485

[4] PASCO Scientific, "PASCO Capstone Software." [Online]. Available: https://www.pasco.com/products/software/capstone
