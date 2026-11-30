-- CSCA: full English lessons (with interactive figures) for every topic csca-prep did not cover (P0, P2–P5, maths).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 0, 1), 'en', $n$## Quick summary
- SI base units: m, kg, s, A, K, mol, cd. Every other unit is built from them (N = kg·m/s², J = N·m, W = J/s, Pa = N/m²).
- Prefixes: G 10⁹, M 10⁶, k 10³, c 10⁻², m 10⁻³, μ 10⁻⁶, n 10⁻⁹.
- Scientific notation: one non-zero digit before the point × a power of ten, e.g. 0.00052 = 5.2 × 10⁻⁴.
- Speed: 1 m/s = 3.6 km/h, so km/h ÷ 3.6 = m/s (36 km/h = 10 m/s, 72 km/h = 20 m/s).

::w[number-line] {"intervals": "", "min": -9, "max": 9, "points": [-6, -3, 3, 6, 9]} || Powers of ten on a line: μ (−6), m (−3), k (3), M (6), G (9).

## Key ideas
- Check a formula by its units: both sides must have the same units.
- Multiply powers of ten by adding the exponents, divide by subtracting.
- Change every quantity to SI units BEFORE substituting into a formula.

## Formulas
:::formula
$$1\ \text{km/h} = \frac{1000\ \text{m}}{3600\ \text{s}} = \frac{1}{3.6}\ \text{m/s}$$
km/h to m/s: divide by 3.6.

**When:** Any speed given in km/h.
:::
:::formula
$$10^a \times 10^b = 10^{a+b},\quad \frac{10^a}{10^b} = 10^{a-b}$$
Exponent rules for powers of ten.

**When:** Every calculation with μ, n, k, M prefixes.
:::

## Worked example
:::example A charge of 4 μC is multiplied by a field of 3 × 10⁵ N/C. Write the force in newtons.
---
1. 4 μC = 4 × 10⁻⁶ C.
2. F = 4 × 10⁻⁶ × 3 × 10⁵ = 12 × 10⁻¹ N.
3. = 1.2 N.

**Answer:** 1.2 N
:::

## Common mistakes
:::mistake
- Multiplying km/h by 3.6 instead of dividing.
- Reading μ (micro, 10⁻⁶) as m (milli, 10⁻³).
- Leaving cm or g in a formula that needs m and kg.
:::

## No-calculator tricks
:::tip
- Common speeds: 18 km/h = 5 m/s, 54 km/h = 15 m/s, 90 km/h = 25 m/s, 108 km/h = 30 m/s.
- 12 × 10⁻¹ = 1.2: move the point one place left for each −1.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 0, 2), 'en', $n$## Quick summary
- A vector has size and direction; add vectors tip-to-tail (or by the parallelogram).
- Resolve a vector F at angle θ to the x-axis: Fₓ = F cos θ, Fᵧ = F sin θ.
- Add vectors by adding their components, then R = √(Rₓ² + Rᵧ²), tan α = Rᵧ/Rₓ.
- Two forces A and B: the resultant lies between |A − B| and A + B.

::w[vector-2d] {"ax": 4, "ay": 3, "bx": 0, "by": 0, "op": "components"} || Drag A: its x- and y-parts change; |A| = √(Aₓ² + Aᵧ²).

## Key ideas
- cos goes with the side NEXT to the angle, sin with the side OPPOSITE it.
- Perpendicular vectors: R = √(A² + B²). Same direction: A + B. Opposite: |A − B|.
- CSCA uses sin 37° = 0.6, cos 37° = 0.8 (the 3-4-5 triangle).

## See it move
::w[vector-2d] {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"} || 3 N east + 4 N north: resultant 5 N (orange).


## Formulas
:::formula
$$R = \sqrt{A^2 + B^2 + 2AB\cos\theta}$$
Resultant of two vectors with angle θ between them.

**When:** Two forces at an angle.
:::
:::formula
$$F_x = F\cos\theta,\quad F_y = F\sin\theta$$
Components of F (θ from the x-axis).

**When:** Inclines, pulls at an angle, projectiles.
:::

## Worked example
:::example A 10 N force acts at 37° above the horizontal. Find its components.
---
1. Fₓ = 10 cos 37° = 10 × 0.8 = 8 N.
2. Fᵧ = 10 sin 37° = 10 × 0.6 = 6 N.
3. Check: √(8² + 6²) = 10 ✓

**Answer:** 8 N horizontal, 6 N vertical
:::

## Common mistakes
:::mistake
- Adding sizes of perpendicular vectors (3 + 4 = 7 instead of 5).
- Swapping sin and cos when θ is measured from the vertical.
:::

## No-calculator tricks
:::tip
- Learn 3-4-5, 6-8-10, 5-12-13: resultants come out whole.
- Equal forces at 120° have a resultant equal to each one.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 0, 3), 'en', $n$## Quick summary
- Slope of a graph = rate of change (rise ÷ run, with units).
- Area under a graph = the accumulated quantity (units of y × units of x).
- x–t slope = velocity; v–t slope = acceleration; v–t area = displacement; F–t area = impulse; F–x area = work.

::w[motion-graph] {"mode": "v-t", "u": 2, "a": 2, "t_end": 4} || Slope = 2 m/s²; the shaded area grows to 24 m.

## Key ideas
- A straight line = constant rate; a curve = changing rate.
- Area below the time axis counts as negative displacement.
- Read units off both axes first — they tell you what the slope and the area mean.

## See it move
::w[force-time] {"shape": "triangle", "F": 20, "t": 2, "m": 2, "u": 0} || Area under F–t = impulse = ½ × 20 × 2 = 20 N·s.


## Formulas
:::formula
$$\text{slope} = \frac{\Delta y}{\Delta x},\quad \text{area} = \int y\,dx$$
Rate and total from a graph.

**When:** Any graph question.
:::

## Worked example
:::example A v–t graph rises in a straight line from 2 m/s to 10 m/s in 4 s. Find a and the displacement.
---
1. a = slope = (10 − 2)/4 = 2 m/s².
2. Area = trapezium = ½(2 + 10) × 4 = 24 m.

**Answer:** a = 2 m/s², s = 24 m
:::

## Common mistakes
:::mistake
- Reading the height of a v–t graph as the distance.
- Forgetting ½ for a triangle area.
:::

## No-calculator tricks
:::tip
- Trapezium area = average height × width.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 1), 'en', $n$## Quick summary
- Like charges repel, unlike charges attract. Charge is conserved and comes in multiples of e = 1.6 × 10⁻¹⁹ C.
- Coulomb's law: F = kq₁q₂/r², k = 9 × 10⁹ N·m²/C². F doubles when one charge doubles; F falls to ¼ when r doubles.
- Two identical conductors touched together share the total charge equally: (q₁ + q₂)/2 each.

::w[field-lines] {"q1": 1, "q2": 1} || Two like charges: the lines push apart — repulsion.

## Key ideas
- Use the sizes of the charges for the size of F; decide attract/repel from the signs.
- With several charges, find each force separately and add them as vectors.
- Change μC to C (× 10⁻⁶) before using k.

## See it move
::w[field-lines] {"q1": 1, "q2": -1} || Unlike charges: lines run from + to − — attraction.


## Formulas
:::formula
$$F = k\frac{q_1 q_2}{r^2}$$
Force between two point charges.

**When:** Any two-charge force or ratio question.
:::
:::formula
$$q_1' = q_2' = \frac{q_1 + q_2}{2}$$
Charge after touching two identical spheres.

**When:** Contact/sharing questions.
:::

## Worked example
:::example Two charges of 2 μC and 3 μC are 0.3 m apart. Find the force.
---
1. F = 9 × 10⁹ × 2 × 10⁻⁶ × 3 × 10⁻⁶ / 0.3².
2. = 9 × 10⁹ × 6 × 10⁻¹² / 0.09 = 0.054 / 0.09.
3. = 0.6 N (repulsion).

**Answer:** 0.6 N
:::

## Common mistakes
:::mistake
- Dividing by r instead of r².
- Adding |q₁| + |q₂| when spheres with opposite charges touch — keep the signs.
- Forgetting both μ factors (10⁻¹² in total).
:::

## No-calculator tricks
:::tip
- Ratio trick: F′/F = (q₁′/q₁)(q₂′/q₂)(r/r′)².
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 2), 'en', $n$## Quick summary
- Electric field E = force per coulomb on a small positive test charge: E = F/q (N/C = V/m).
- Point charge: E = kQ/r², pointing away from + and towards −.
- Field lines: start on +, end on −, never cross; closer lines = stronger field.
- Uniform field between parallel plates: E = U/d.

::w[field-lines] {"q1": 2, "q2": 0} || A single + charge: lines point straight out; crowded close to the charge (strong field).

## Key ideas
- A negative charge feels a force OPPOSITE to E.
- Add fields as vectors: between unlike charges they add, at the midpoint of equal like charges they cancel.
- F = qE works for any field; E = kQ/r² only for a point charge.

## See it move
::w[field-lines] {"q1": 1, "q2": -1} || Between unlike charges both fields point from + to −, so they add.


## Formulas
:::formula
$$E = \frac{F}{q} = k\frac{Q}{r^2}$$
Field strength.

**When:** Force on a charge, field of a point charge.
:::
:::formula
$$E = \frac{U}{d}$$
Uniform field between plates.

**When:** Parallel-plate questions.
:::

## Worked example
:::example A 2 μC charge is in a field of 3 × 10³ N/C. Find the force.
---
1. F = qE = 2 × 10⁻⁶ × 3 × 10³.
2. = 6 × 10⁻³ N.

**Answer:** 6 × 10⁻³ N
:::

## Common mistakes
:::mistake
- Using r instead of r/2 for the midpoint of two charges.
- Cancelling the fields of OPPOSITE charges between them (they add).
:::

## No-calculator tricks
:::tip
- Doubling r → E ÷ 4; tripling → E ÷ 9.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 3), 'en', $n$## Quick summary
- Potential difference U_AB = W_AB / q: work done by the field per coulomb from A to B (1 V = 1 J/C).
- Moving along a field line the potential FALLS.
- A + charge released from rest moves to lower potential; its PE turns into KE: qU = ½mv².
- Equipotential surfaces are perpendicular to field lines; no work is done moving along them.

::w[field-lines] {"q1": 1, "q2": -1} || Potential falls along each line, from + to −.

## Key ideas
- Keep the signs: W_AB = q(V_A − V_B).
- Negative work by the field on a + charge → it moved to HIGHER potential.
- eV: 1 eV = 1.6 × 10⁻¹⁹ J.

## Formulas
:::formula
$$W_{AB} = qU_{AB} = q(V_A - V_B)$$
Work done by the field.

**When:** Any work–potential question.
:::
:::formula
$$qU = \tfrac12 mv^2$$
Speed gained from rest through U.

**When:** Accelerating charges.
:::

## Worked example
:::example A +5 μC charge moves through 200 V. How much work does the field do?
---
1. W = qU = 5 × 10⁻⁶ × 200.
2. = 1 × 10⁻³ J.

**Answer:** 1 × 10⁻³ J
:::

## Common mistakes
:::mistake
- Dividing W by U instead of q.
- Losing the minus sign when the work is negative.
:::

## No-calculator tricks
:::tip
- μC × V = μJ: 5 μC × 200 V = 1000 μJ = 10⁻³ J.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 4), 'en', $n$## Quick summary
- Current I = q/t (A = C/s); conventional current flows from + to − outside the cell (opposite to electrons).
- Ohm's law: U = IR for a resistor at constant temperature.
- Resistance of a wire: R = ρL/A — longer → bigger, thicker → smaller.
- Stretching a wire to n times its length (same volume) multiplies R by n².

::w[circuit] {"mode": "series", "E": 15, "r": 0, "R1": 5, "R2": 0.0001} || One resistor: I = U/R = 15/5 = 3 A.

## Key ideas
- R depends on the wire, not on the current through it.
- Cutting a wire into n equal pieces: each piece R/n.
- I = nevA in a conductor (n = free electrons per m³).

## Formulas
:::formula
$$I = \frac{q}{t},\quad U = IR$$
Current and Ohm's law.

**When:** Most circuit numbers.
:::
:::formula
$$R = \rho\frac{L}{A}$$
Resistance from the wire's shape.

**When:** Length/area change questions.
:::

## Worked example
:::example 12 C passes through a 5 Ω resistor in 4 s. Find the voltage.
---
1. I = q/t = 12/4 = 3 A.
2. U = IR = 3 × 5 = 15 V.

**Answer:** 15 V
:::

## Common mistakes
:::mistake
- Using q instead of I in U = IR.
- Thinking a stretched wire's R just doubles (it is ×4 for double length).
:::

## No-calculator tricks
:::tip
- Same material, same volume: R ∝ L².
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 5), 'en', $n$## Quick summary
- Series: same current, voltages add, R = R₁ + R₂ (+ …).
- Parallel: same voltage, currents add, 1/R = 1/R₁ + 1/R₂; for two: R = R₁R₂/(R₁ + R₂).
- Current divides inversely to resistance in parallel: I₁ : I₂ = R₂ : R₁.
- Parallel total is smaller than the smallest branch.

::w[circuit] {"mode": "parallel", "E": 12, "r": 0, "R1": 6, "R2": 3} || Same 12 V across both: 2 A and 4 A, total 6 A; combined R = 2 Ω.

## Key ideas
- Simplify step by step: parallel groups first, then series.
- Voltage divides in proportion to R in series.
- Nice pairs: 6‖3 = 2, 4‖12 = 3, 12‖6 = 4, 20‖30 = 12.

## See it move
::w[circuit] {"mode": "series", "E": 12, "r": 0, "R1": 6, "R2": 3} || Series: one current 12/9 ≈ 1.33 A; the 6 Ω takes the larger share of the voltage.


## Formulas
:::formula
$$R_s = R_1 + R_2,\quad R_p = \frac{R_1R_2}{R_1 + R_2}$$
Combining two resistors.

**When:** Every combination question.
:::

## Worked example
:::example 6 Ω and 3 Ω in parallel across 12 V. Find the total current.
---
1. R = 6 × 3/(6 + 3) = 2 Ω.
2. I = 12/2 = 6 A (4 A + 2 A in the branches).

**Answer:** 6 A
:::

## Common mistakes
:::mistake
- Adding parallel resistances.
- Inverting the current ratio (bigger R takes LESS current).
:::

## No-calculator tricks
:::tip
- Equal resistors: n in parallel → R/n.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 6), 'en', $n$## Quick summary
- EMF E = energy given per coulomb by the cell; part is lost inside it: E = I(R + r).
- Terminal voltage U = E − Ir = IR (less than E when current flows).
- Power: P = UI = I²R = U²/R; energy W = Pt (1 kWh = 3.6 × 10⁶ J).

::w[circuit] {"mode": "series", "E": 12, "r": 1, "R1": 5, "R2": 0.0001} || Drag r: the current falls and the terminal voltage drops below E.

## Key ideas
- Short circuit (R = 0): I = E/r, the biggest current.
- Open circuit (no current): U = E.
- Pick the power form that uses what you know (same I → I²R; same U → U²/R).

## Formulas
:::formula
$$I = \frac{E}{R + r},\quad U = E - Ir$$
Closed-circuit Ohm's law.

**When:** Any cell with internal resistance.
:::
:::formula
$$P = UI = I^2R = \frac{U^2}{R}$$
Electrical power.

**When:** Heating, bulbs, efficiency.
:::

## Worked example
:::example A 12 V cell with r = 1 Ω drives a 5 Ω resistor. Find I and the terminal voltage.
---
1. I = 12/(5 + 1) = 2 A.
2. U = IR = 2 × 5 = 10 V (= 12 − 2 × 1).

**Answer:** 2 A, 10 V
:::

## Common mistakes
:::mistake
- Ignoring r (12/5 = 2.4 A).
- Using E as the terminal voltage.
:::

## No-calculator tricks
:::tip
- P = U²/R: halving R doubles the power at fixed U.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 7), 'en', $n$## Quick summary
- Magnetic field strength B = F/(IL) for a wire perpendicular to the field (unit: tesla, T = N/(A·m) = Wb/m²).
- Field lines run N → S outside a magnet; around a straight current they are circles (right-hand grip rule).
- Magnetic flux Φ = BS when the area is perpendicular to B (unit weber, Wb).

::w[vector-2d] {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"} || Fields from two sources add as vectors: 3 mT + 4 mT at right angles → 5 mT.

## Key ideas
- A solenoid's field inside is uniform, like a bar magnet's.
- Φ = BS cos θ, θ between B and the area's normal.
- B is a vector: fields from two sources add as vectors.

## Formulas
:::formula
$$B = \frac{F}{IL},\quad \Phi = BS$$
Field strength and flux.

**When:** Definition and flux questions.
:::

## Worked example
:::example A 0.5 m wire carrying 4 A at right angles to a field feels 0.6 N. Find B.
---
1. B = F/(IL) = 0.6/(4 × 0.5).
2. = 0.3 T.

**Answer:** 0.3 T
:::

## Common mistakes
:::mistake
- Multiplying instead of dividing (B = FIL).
- Confusing T (field) with Wb (flux).
:::

## No-calculator tricks
:::tip
- T = Wb/m²: flux ÷ area gives field.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 8), 'en', $n$## Quick summary
- Force on a current in a field (Ampère force): F = BIL sin θ, θ = angle between the wire and B.
- Biggest when the wire is perpendicular to B, zero when parallel.
- Direction: left-hand rule — First finger Field, seCond finger Current, thuMb Motion (force).

::w[vector-2d] {"ax": 4, "ay": 0, "bx": 0, "by": 3, "op": "add"} || F is perpendicular to both I and B: think of three mutually perpendicular directions (here I along x, B along y, F out of the page).

## Key ideas
- The force is perpendicular to BOTH the wire and B.
- Parallel wires: same-direction currents attract, opposite repel.
- Motor principle: forces on the two sides of a coil make a turning couple.

## Formulas
:::formula
$$F = BIL\sin\theta$$
Force on a current-carrying wire.

**When:** Any wire-in-field question.
:::

## Worked example
:::example A 0.2 m wire carries 5 A perpendicular to a 0.4 T field. Find F.
---
1. F = BIL = 0.4 × 5 × 0.2.
2. = 0.4 N.

**Answer:** 0.4 N
:::

## Common mistakes
:::mistake
- Forgetting sin θ for a tilted wire.
- Expecting a force when the wire is parallel to B.
:::

## No-calculator tricks
:::tip
- sin 30° = ½: a wire at 30° feels half the maximum force.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 9), 'en', $n$## Quick summary
- A charge moving in a magnetic field feels the Lorentz force F = qvB sin θ.
- The force is perpendicular to the velocity, so it changes only the DIRECTION: speed and KE stay the same.
- For v ⟂ B the charge moves in a circle: qvB = mv²/r → r = mv/(qB).

::w[circular-motion] {"r": 2, "v": 4, "m": 1, "show": "forces"} || The magnetic force always points to the centre: uniform circular motion.

## Key ideas
- Moving parallel to B: no force.
- A charge at rest: no magnetic force at all.
- Electron (negative): force opposite to the left-hand rule result for a + charge.

## Formulas
:::formula
$$F = qvB\sin\theta,\quad r = \frac{mv}{qB}$$
Lorentz force and circle radius.

**When:** Charged particles in a field.
:::

## Worked example
:::example A 2 × 10⁻⁶ C charge moves at 10³ m/s perpendicular to a 0.5 T field. Find F.
---
1. F = qvB = 2 × 10⁻⁶ × 10³ × 0.5.
2. = 1 × 10⁻³ N.

**Answer:** 1 × 10⁻³ N
:::

## Common mistakes
:::mistake
- Thinking the magnetic force speeds the particle up.
- Exponent slips with 10⁻⁶ × 10³.
:::

## No-calculator tricks
:::tip
- Faster particle → bigger circle (r ∝ v).
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 10), 'en', $n$## Quick summary
- Changing magnetic flux through a circuit induces an emf (Faraday): ε = NΔΦ/Δt.
- A rod of length L moving at v perpendicular to B: ε = BLv.
- The induced current I = ε/R feels a force F = BIL that OPPOSES the motion — keeping a constant speed needs an equal pull.

::w[function-plotter] {"fn": "2*x", "xmin": 0, "xmax": 5, "ymin": 0, "ymax": 10, "mark_roots": false} || ε = BLv grows in a straight line with speed (here BL = 2).

## Key ideas
- No change of flux → no induced emf (a steady strong magnet does nothing).
- Flux can change by changing B, the area, or the angle.
- Power needed = Fv = ε²/R.

## Formulas
:::formula
$$\varepsilon = N\frac{\Delta\Phi}{\Delta t},\quad \varepsilon = BLv$$
Induced emf.

**When:** Coils and moving rods.
:::
:::formula
$$F = BIL = \frac{B^2L^2v}{R}$$
Braking force on the rod.

**When:** Force needed for constant speed.
:::

## Worked example
:::example A rod (L = 0.4 m) slides at 5 m/s in B = 0.5 T; total R = 0.5 Ω. Find the force needed for constant speed.
---
1. ε = BLv = 0.5 × 0.4 × 5 = 1 V.
2. I = ε/R = 2 A.
3. F = BIL = 0.5 × 2 × 0.4 = 0.4 N.

**Answer:** 0.4 N
:::

## Common mistakes
:::mistake
- Forgetting that the induced current makes a braking force.
- Using N = 1 for a coil with many turns.
:::

## No-calculator tricks
:::tip
- Doubling v doubles ε, I and F, and quadruples the power.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 2, 11), 'en', $n$## Quick summary
- Lenz's law: the induced current flows so that its effects OPPOSE the change that caused it.
- Magnet approaching a coil → the near face becomes the same pole (repels). Magnet leaving → opposite pole (attracts it back).
- It is energy conservation: you must do work against the induced effect.

## Key ideas
- Opposes the CHANGE in flux, not the flux itself.
- Flux decreasing → induced field points the SAME way as the original.
- A falling magnet through a copper tube falls slowly.

## Formulas
:::formula
$$\varepsilon = -N\frac{\Delta\Phi}{\Delta t}$$
The minus sign is Lenz's law.

**When:** Direction questions.
:::

## Worked example
:::example The N pole of a magnet is pushed into a coil. Which pole forms at the near face?
---
1. The flux into the coil increases.
2. The coil opposes this by pushing the magnet back.
3. So the near face becomes N.

**Answer:** N pole (repels)
:::

## Common mistakes
:::mistake
- Saying the induced field always opposes the magnet's field.
- Thinking a stationary magnet in a coil induces a current.
:::

## No-calculator tricks
:::tip
- Approach → repel; leave → attract.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 3, 1), 'en', $n$## Quick summary
- Matter is made of molecules in constant random motion; Brownian motion is the evidence.
- Temperature measures the AVERAGE kinetic energy of the molecules: Ē = (3/2)kT.
- At the same temperature all ideal gases have the same average KE; lighter molecules move faster.

::w[wave] {"type": "longitudinal", "f": 1, "lambda": 2, "A": 1} || Molecules jiggle about their places all the time; hotter means faster jiggling.

## Key ideas
- Heat is energy transferred; temperature is a property of the body.
- Molecules have a spread of speeds; only the average is fixed by T.
- Absolute zero (0 K = −273 °C) is where molecular motion is smallest.

## Formulas
:::formula
$$\bar E_k = \tfrac32 kT$$
Average KE per molecule (k = 1.38 × 10⁻²³ J/K).

**When:** Temperature–energy questions.
:::

## Worked example
:::example The kelvin temperature of a gas doubles. What happens to the average KE of its molecules?
---
1. Ē ∝ T.
2. T × 2 → Ē × 2.

**Answer:** It doubles
:::

## Common mistakes
:::mistake
- Using °C in Ē ∝ T.
- Thinking every molecule has the same speed.
:::

## No-calculator tricks
:::tip
- Ē doubles → v_rms × √2.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 3, 2), 'en', $n$## Quick summary
- Ideal gas: PV = nRT (T in kelvin). Fixed amount of gas: P₁V₁/T₁ = P₂V₂/T₂.
- Constant T (isothermal): PV = const. Constant P (isobaric): V/T = const. Constant V (isochoric): P/T = const.
- Always change °C to K: T = t + 273.

::w[function-plotter] {"fn": "6/x", "xmin": 0.5, "xmax": 6, "ymin": 0, "ymax": 12, "mark_roots": false} || Isothermal: P = const/V — halve the volume, double the pressure.

## Key ideas
- Pick the law by what stays fixed.
- Doubling T (in K) at constant P doubles V.
- A sealed rigid container = constant volume.

## Formulas
:::formula
$$\frac{P_1V_1}{T_1} = \frac{P_2V_2}{T_2}$$
Combined gas law.

**When:** Any change of state of a fixed gas.
:::
:::formula
$$PV = nRT$$
Ideal gas equation (R = 8.31 J/(mol·K)).

**When:** Moles, absolute values.
:::

## Worked example
:::example At constant pressure a gas has V = 2 L at 300 K. Find V at 450 K.
---
1. V/T constant: V₂ = 2 × 450/300.
2. = 3 L.

**Answer:** 3 L
:::

## Common mistakes
:::mistake
- Using Celsius in the ratios.
- Inverting the ratio (getting 1.33 L).
:::

## No-calculator tricks
:::tip
- 27 °C = 300 K, 127 °C = 400 K, 327 °C = 600 K.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 3, 3), 'en', $n$## Quick summary
- First law: ΔU = Q + W, with Q = heat ADDED to the gas and W = work done ON the gas.
- 'The gas does 200 J of work' means W = −200 J.
- Ideal gas: U depends only on T, so isothermal → ΔU = 0; adiabatic → Q = 0.

::w[energy-ramp] {"h": 5, "m": 1, "mu": 0.2, "track": "bowl"} || Energy is only moved around: the red 'lost' bar is energy that left as heat.

## Key ideas
- Expansion: gas does work (W < 0). Compression: work done on the gas (W > 0).
- Heat given out: Q < 0.
- Quick adiabatic compression heats a gas (bicycle pump).

## Formulas
:::formula
$$\Delta U = Q + W$$
Energy bookkeeping (W on the gas).

**When:** Every first-law question.
:::

## Worked example
:::example A gas absorbs 500 J of heat and does 200 J of work. Find ΔU.
---
1. Q = +500 J, W = −200 J (work done BY the gas).
2. ΔU = 500 − 200 = 300 J.

**Answer:** +300 J
:::

## Common mistakes
:::mistake
- Adding the work done by the gas.
- Forgetting the sign of heat given out.
:::

## No-calculator tricks
:::tip
- Isothermal ideal gas: heat in = work out.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 4, 1), 'en', $n$## Quick summary
- Law of reflection: angle of incidence = angle of reflection, both measured from the NORMAL.
- Angle between incident and reflected rays = 2i.
- Plane mirror: image as far behind as the object is in front, same size, upright, laterally inverted, virtual.
- Turning a mirror by θ turns the reflected ray by 2θ.

::w[rays] {"mode": "reflect", "angle": 60} || i = r = 60°, so the rays are 120° apart.

## Key ideas
- A ray at angle a to the SURFACE has i = 90° − a.
- To see your full height you need a mirror half your height.

## Formulas
:::formula
$$i = r,\quad \angle(\text{incident}, \text{reflected}) = 2i$$
Reflection.

**When:** Every mirror angle question.
:::

## Worked example
:::example A ray makes 30° with a mirror's surface. Find the angle between the incident and reflected rays.
---
1. i = 90° − 30° = 60°.
2. Angle between rays = 2 × 60° = 120°.

**Answer:** 120°
:::

## Common mistakes
:::mistake
- Using the angle with the surface as i.
- Forgetting the factor 2.
:::

## No-calculator tricks
:::tip
- Object–image distance = 2 × object–mirror distance.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 4, 2), 'en', $n$## Quick summary
- Refraction: light bends when its speed changes. Snell: n₁ sin i = n₂ sin r; from air, n = sin i / sin r.
- n = c/v: light is slower in a denser medium (glass n ≈ 1.5, v = 2 × 10⁸ m/s).
- Into a denser medium the ray bends TOWARDS the normal; frequency stays the same, wavelength shortens.

::w[rays] {"mode": "refract", "n1": 1, "n2": 1.41, "angle": 45} || n = √2: a 45° ray refracts to 30°, towards the normal.

## Key ideas
- Angles are from the normal.
- λ_medium = λ_air / n.
- Real depth / apparent depth = n.

## Formulas
:::formula
$$n = \frac{\sin i}{\sin r} = \frac{c}{v}$$
Refractive index.

**When:** Snell's-law questions.
:::

## Worked example
:::example Light goes from air into a medium: i = 45°, r = 30°. Find n.
---
1. n = sin 45°/sin 30° = (√2/2)/(1/2).
2. = √2.

**Answer:** √2
:::

## Common mistakes
:::mistake
- Writing sin r / sin i.
- Thinking the frequency changes.
:::

## No-calculator tricks
:::tip
- sin 60°/sin 30° = √3; sin 45°/sin 30° = √2.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 4, 3), 'en', $n$## Quick summary
- Total internal reflection (TIR) happens when light goes from a denser to a rarer medium at an angle above the critical angle C.
- sin C = 1/n (to air). n = √2 → C = 45°; n = 2 → C = 30°.
- Uses: optical fibres, prisms in binoculars, diamonds' sparkle.

::w[rays] {"mode": "refract", "n1": 1.5, "n2": 1, "angle": 50} || Glass to air at 50° > C ≈ 42°: no refracted ray — total internal reflection. Drag i below 42°.

## Key ideas
- Both conditions are needed: denser → rarer AND i > C.
- At i = C the refracted ray grazes the surface (r = 90°).

## Formulas
:::formula
$$\sin C = \frac{1}{n}$$
Critical angle (medium to air).

**When:** TIR questions.
:::

## Worked example
:::example Find the critical angle for a medium with n = 2/√3.
---
1. sin C = 1/n = √3/2.
2. C = 60°.

**Answer:** 60°
:::

## Common mistakes
:::mistake
- Using sin C = n.
- Expecting TIR going from air into glass.
:::

## No-calculator tricks
:::tip
- n = 2 → 30°, √2 → 45°, 2/√3 → 60°.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 4, 4), 'en', $n$## Quick summary
- Two coherent sources (same frequency, constant phase difference) make a steady interference pattern.
- Bright fringe: path difference = nλ; dark fringe: (n + ½)λ.
- Double slit: fringe spacing Δx = Lλ/d.

::w[wave] {"type": "transverse", "f": 1, "lambda": 2, "A": 1} || Crest + crest = bright (in step); crest + trough = dark.

## Key ideas
- Wider fringes: longer λ, farther screen, closer slits.
- Red light (long λ) gives wider fringes than blue.
- Convert nm (10⁻⁹) and mm (10⁻³) to metres first.

## Formulas
:::formula
$$\Delta x = \frac{L\lambda}{d}$$
Fringe spacing.

**When:** Young's double-slit numbers.
:::

## Worked example
:::example d = 0.25 mm, L = 1.5 m, λ = 500 nm. Find Δx.
---
1. Δx = 1.5 × 500 × 10⁻⁹ / (0.25 × 10⁻³).
2. = 3 × 10⁻³ m = 3 mm.

**Answer:** 3 mm
:::

## Common mistakes
:::mistake
- Swapping the bright and dark conditions.
- nm/mm conversion slips.
:::

## No-calculator tricks
:::tip
- Δx ∝ λ: switching from 600 nm to 400 nm makes the fringes 2/3 as wide.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 4, 5), 'en', $n$## Quick summary
- Diffraction: waves spread out after passing a gap or an edge.
- Most noticeable when the gap is about the same size as the wavelength.
- Single slit: a wide bright central band with fainter bands at the sides; a narrower slit gives a WIDER pattern.

::w[wave] {"type": "transverse", "f": 1, "lambda": 3, "A": 1} || Long wavelengths spread round obstacles of similar size.

## Key ideas
- Sound (λ ~ 1 m) diffracts round doors; light (λ ~ 500 nm) needs tiny slits.
- Interference and diffraction show that light is a wave.

## Formulas
:::formula
$$\text{noticeable when } a \approx \lambda$$
Condition for strong diffraction.

**When:** Conceptual questions.
:::

## Worked example
:::example Why can you hear but not see someone around a corner?
---
1. Sound wavelengths are similar to door widths, so sound diffracts a lot.
2. Light wavelengths are about a million times smaller, so it hardly spreads.

**Answer:** λ_sound ≈ gap ≫ λ_light
:::

## Common mistakes
:::mistake
- Thinking a bigger slit gives more diffraction.
- Saying light cannot diffract.
:::

## No-calculator tricks
:::tip
- Narrower slit → wider central band.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 5, 1), 'en', $n$## Quick summary
- Light comes in photons of energy E = hf.
- Einstein: hf = W + KE_max (W = work function). No emission if hf < W, however bright the light.
- Stopping voltage: eU_s = KE_max. Brighter light → MORE electrons, not faster ones.

::w[function-plotter] {"fn": "(x>2)*(x-2)", "xmin": 0, "xmax": 6, "ymin": 0, "ymax": 4, "mark_roots": false} || KE_max vs photon energy: zero below W = 2 eV, then a straight line of slope 1.

## Key ideas
- Threshold frequency f₀ = W/h.
- 1 eV = 1.6 × 10⁻¹⁹ J; working in eV avoids big exponents.
- KE_max depends only on f (and the metal).

## Formulas
:::formula
$$hf = W + KE_{\max},\quad eU_s = KE_{\max}$$
Photoelectric equation.

**When:** Every photoelectric question.
:::

## Worked example
:::example Photons of 5.0 eV hit a metal with W = 2.0 eV. Find KE_max and the stopping voltage.
---
1. KE_max = 5.0 − 2.0 = 3.0 eV.
2. U_s = 3.0 V.

**Answer:** 3.0 eV, 3.0 V
:::

## Common mistakes
:::mistake
- Adding W instead of subtracting.
- Thinking intensity raises KE_max.
:::

## No-calculator tricks
:::tip
- In eV, KE_max and U_s have the same number.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 5, 2), 'en', $n$## Quick summary
- Rutherford: most of an atom is empty; its mass and positive charge are in a tiny nucleus.
- Bohr (hydrogen): energy levels Eₙ = −13.6/n² eV. A jump down emits a photon of energy E_upper − E_lower.
- Ionisation energy of hydrogen from the ground state: 13.6 eV.

::w[function-plotter] {"fn": "-13.6/x^2", "xmin": 1, "xmax": 6, "ymin": -14, "ymax": 1, "mark_roots": false} || Eₙ = −13.6/n²: the levels crowd together towards 0 as n grows (read the curve at n = 1, 2, 3 …).

## Key ideas
- E₁ = −13.6, E₂ = −3.4, E₃ = −1.51, E₄ = −0.85 eV.
- Photon energy is a DIFFERENCE of two levels.
- From level n, the number of possible lines is n(n − 1)/2.

## Formulas
:::formula
$$E_n = -\frac{13.6}{n^2}\ \text{eV},\quad hf = E_m - E_n$$
Bohr energy levels.

**When:** Line-spectrum questions.
:::

## Worked example
:::example An electron falls from n = 2 to n = 1. Find the photon energy.
---
1. E₂ − E₁ = −3.4 − (−13.6).
2. = 10.2 eV.

**Answer:** 10.2 eV
:::

## Common mistakes
:::mistake
- Giving one level's energy as the photon's.
- Sign slips with negative levels.
:::

## No-calculator tricks
:::tip
- 2 → 1: 10.2 eV; 3 → 2: 1.89 eV; 4 → 2: 2.55 eV.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 5, 3), 'en', $n$## Quick summary
- α decay: A − 4, Z − 2. β⁻ decay: A same, Z + 1. γ: no change in A or Z.
- Half-life T: after each T, half the remaining nuclei are left: N = N₀(½)^(t/T).
- Penetration: α stopped by paper, β by a few mm of aluminium, γ needs thick lead.

::w[decay] {"T": 4, "N0": 80} || Each half-life halves what is left: 80 → 40 → 20 → 10.

## Key ideas
- Count half-lives first: t/T.
- Decay is not linear — never subtract equal amounts.
- Mass number and charge balance in every equation.

## Formulas
:::formula
$$N = N_0\left(\tfrac12\right)^{t/T}$$
Radioactive decay.

**When:** Half-life questions.
:::

## Worked example
:::example T = 4 days. How much of 80 g is left after 12 days?
---
1. 12/4 = 3 half-lives.
2. 80 → 40 → 20 → 10 g.

**Answer:** 10 g
:::

## Common mistakes
:::mistake
- Linear decay (80 − 3 × 20).
- Miscounting half-lives.
:::

## No-calculator tricks
:::tip
- After 3 half-lives 1/8 remains; after 4, 1/16.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_phy', 5, 4), 'en', $n$## Quick summary
- In nuclear reactions mass number and charge are conserved; the mass defect Δm becomes energy E = Δmc².
- Fission: a heavy nucleus splits (nuclear power). Fusion: light nuclei join (the Sun).
- 1 u ≈ 931.5 MeV of energy.

## Key ideas
- Square c: c² = 9 × 10¹⁶ m²/s².
- Binding energy holds the nucleus together; iron is the most stable.

## Formulas
:::formula
$$E = \Delta m\,c^2$$
Mass–energy.

**When:** Energy released questions.
:::

## Worked example
:::example A reaction has a mass defect of 1 × 10⁻²⁹ kg. Find the energy released.
---
1. E = 1 × 10⁻²⁹ × (3 × 10⁸)².
2. = 9 × 10⁻¹³ J.

**Answer:** 9 × 10⁻¹³ J
:::

## Common mistakes
:::mistake
- Using c instead of c².
- Exponent arithmetic slips.
:::

## No-calculator tricks
:::tip
- Δm × 9 × 10¹⁶: just add 16 to the exponent and multiply by 9.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 0, 1), 'en', $n$## Quick summary
- Natural ⊂ integers ⊂ rationals ⊂ reals. Irrational numbers (√2, π) cannot be written as p/q.
- HCF = biggest common factor; LCM = smallest common multiple; HCF × LCM = a × b.
- Order of operations: brackets, powers, × ÷, + −.

::w[number-line] {"intervals": "[-2,3]", "min": -4, "max": 4, "points": [1.41, 3.14]} || √2 ≈ 1.41 and π ≈ 3.14 sit on the line between the rationals.

## Key ideas
- A terminating or repeating decimal is rational.
- Prime factorise to find HCF (lowest powers) and LCM (highest powers).

## Formulas
:::formula
$$\text{HCF}(a,b)\times\text{LCM}(a,b) = ab$$
Link between HCF and LCM.

**When:** Find one from the other.
:::

## Worked example
:::example Find the HCF and LCM of 24 and 36.
---
1. 24 = 2³·3, 36 = 2²·3².
2. HCF = 2²·3 = 12, LCM = 2³·3² = 72.

**Answer:** 12 and 72
:::

## Common mistakes
:::mistake
- Mixing up HCF and LCM.
- Calling 22/7 irrational.
:::

## No-calculator tricks
:::tip
- Check: 12 × 72 = 864 = 24 × 36 ✓
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 0, 2), 'en', $n$## Quick summary
- aᵐ·aⁿ = aᵐ⁺ⁿ, aᵐ/aⁿ = aᵐ⁻ⁿ, (aᵐ)ⁿ = aᵐⁿ, a⁰ = 1, a⁻ⁿ = 1/aⁿ.
- a^(p/q) = (q-th root of a)^p: root first, then power.
- Simplify surds by pulling out square factors: √18 = 3√2. Rationalise: 1/√2 = √2/2.

::w[function-plotter] {"fn": "2^x", "xmin": -3, "xmax": 4, "ymin": 0, "ymax": 12, "mark_roots": false} || y = 2ˣ: every step right doubles y; 2⁻¹ = ½, 2⁰ = 1.

## Key ideas
- (√a)² = a; √a·√b = √(ab); but √(a + b) ≠ √a + √b.
- Write every number as a power of the same base before comparing.

## Formulas
:::formula
$$a^{p/q} = \left(\sqrt[q]{a}\right)^p$$
Fractional index.

**When:** 8^(2/3), 27^(−1/3) …
:::

## Worked example
:::example Evaluate 8^(2/3) · 2^(−1).
---
1. 8^(2/3) = (∛8)² = 4.
2. 4 × ½ = 2.

**Answer:** 2
:::

## Common mistakes
:::mistake
- Treating a negative index as a negative number.
- √(9 + 16) = 3 + 4 (it is 5).
:::

## No-calculator tricks
:::tip
- Powers of 2 up to 2¹⁰ = 1024; powers of 3 up to 3⁵ = 243.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 0, 3), 'en', $n$## Quick summary
- Key identities: (a ± b)² = a² ± 2ab + b², a² − b² = (a + b)(a − b), a³ ± b³ = (a ± b)(a² ∓ ab + b²).
- Factorise x² + px + q by finding two numbers with sum p and product q.
- a² + b² = (a + b)² − 2ab.

## Key ideas
- Expand slowly, sign by sign.
- Look for a common factor first.

## Formulas
:::formula
$$(a+b)^2 = a^2 + 2ab + b^2,\quad a^2 - b^2 = (a+b)(a-b)$$
Core identities.

**When:** Expanding and factorising.
:::

## Worked example
:::example If a + b = 5 and ab = 6, find a² + b².
---
1. a² + b² = (a + b)² − 2ab.
2. = 25 − 12 = 13.

**Answer:** 13
:::

## Common mistakes
:::mistake
- (a + b)² = a² + b² (missing 2ab).
- Sign errors in (x − 3)(x + 2).
:::

## No-calculator tricks
:::tip
- 99² = (100 − 1)² = 9801.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 0, 4), 'en', $n$## Quick summary
- Linear equation: get x alone by doing the same to both sides.
- Two equations, two unknowns: eliminate one letter (make coefficients equal and add/subtract) or substitute.
- Parallel lines (same slope, different intercept) → no solution.

::w[function-plotter] {"fn": "7 - x", "fn2": "x - 1", "xmin": -1, "xmax": 8, "ymin": -2, "ymax": 8, "mark_roots": false} || Two lines meet at the solution (4, 3).

## Key ideas
- Check by substituting back.
- Multiply out fractions first.

## Formulas
:::formula
$$a_1x + b_1y = c_1,\ a_2x + b_2y = c_2$$
Simultaneous equations.

**When:** Two unknowns.
:::

## Worked example
:::example Solve x + y = 7, x − y = 1.
---
1. Add: 2x = 8 → x = 4.
2. y = 3.

**Answer:** x = 4, y = 3
:::

## Common mistakes
:::mistake
- Forgetting to multiply EVERY term when scaling an equation.
:::

## No-calculator tricks
:::tip
- Adding the equations kills y when its coefficients are opposite.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 0, 5), 'en', $n$## Quick summary
- ax² + bx + c = 0: x = [−b ± √(b² − 4ac)]/(2a).
- Discriminant Δ = b² − 4ac: Δ > 0 two roots, Δ = 0 one repeated root, Δ < 0 no real roots.
- Vieta: α + β = −b/a, αβ = c/a.

::w[function-plotter] {"fn": "x^2 - 5*x + 6", "xmin": -1, "xmax": 6, "ymin": -1, "ymax": 6} || The roots 2 and 3 are where the parabola crosses the x-axis.

## Key ideas
- Try factorising first; use the formula when it doesn't factorise.
- Vertex at x = −b/(2a).

## Formulas
:::formula
$$x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}$$
Quadratic formula.

**When:** Any quadratic.
:::
:::formula
$$\alpha + \beta = -\frac{b}{a},\quad \alpha\beta = \frac{c}{a}$$
Vieta.

**When:** Sum/product of roots.
:::

## Worked example
:::example Solve x² − 5x + 6 = 0.
---
1. Numbers with sum 5, product 6: 2 and 3.
2. (x − 2)(x − 3) = 0.

**Answer:** x = 2 or 3
:::

## Common mistakes
:::mistake
- Sign of −b in the formula.
- Dividing by x and losing the root x = 0.
:::

## No-calculator tricks
:::tip
- Δ = 0 ⇔ the parabola just touches the x-axis.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 0, 6), 'en', $n$## Quick summary
- Angles: on a line 180°, round a point 360°, in a triangle 180°.
- Polygon interior sum = (n − 2) × 180°; exterior angles add to 360°.
- Similar figures: lengths × k → areas × k², volumes × k³. Circle: C = 2πr, A = πr².

::w[right-triangle] {"angle": 30, "hyp": 2, "show": "ratios"} || Half an equilateral triangle: sides 1, √3, 2 with angles 30°, 60°, 90°.

## Key ideas
- Isosceles: base angles equal. Equilateral: all 60°.
- Angle in a semicircle is 90°.

## Formulas
:::formula
$$S = (n-2)\times 180^\circ$$
Interior angle sum.

**When:** Polygon questions.
:::

## Worked example
:::example Each interior angle of a regular hexagon?
---
1. Sum = 4 × 180° = 720°.
2. 720° ÷ 6 = 120°.

**Answer:** 120°
:::

## Common mistakes
:::mistake
- Using n × 180°.
- Area ratio = length ratio (it is squared).
:::

## No-calculator tricks
:::tip
- Regular polygon exterior angle = 360°/n.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 1, 1), 'en', $n$## Quick summary
- A set is a collection of distinct objects; x ∈ A means x is an element of A.
- A ⊆ B: every element of A is in B. ∅ is a subset of every set.
- A set with n elements has 2ⁿ subsets and 2ⁿ − 1 proper subsets.

::w[venn] {"op": "and"} || A ⊆ B would mean circle A lies completely inside B.

## Key ideas
- ∈ is for elements, ⊆ for sets.
- Set-builder {x | condition}: solve the condition to list the elements.
- ℕ ⊂ ℤ ⊂ ℚ ⊂ ℝ.

## Formulas
:::formula
$$|P(A)| = 2^n$$
Number of subsets.

**When:** Counting subsets.
:::

## Worked example
:::example A = {x | x² − 3x + 2 = 0}. List A and count its subsets.
---
1. x² − 3x + 2 = (x − 1)(x − 2) = 0.
2. A = {1, 2}, 2² = 4 subsets: ∅, {1}, {2}, {1, 2}.

**Answer:** A = {1, 2}; 4 subsets
:::

## Common mistakes
:::mistake
- Writing 1 ⊆ A instead of 1 ∈ A.
- Forgetting ∅ when counting subsets.
:::

## No-calculator tricks
:::tip
- n = 3 → 8 subsets, 7 proper.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 1, 2), 'en', $n$## Quick summary
- A ∩ B: in both. A ∪ B: in either. A − B: in A but not B. Aᶜ: not in A.
- With intervals, draw both on a number line first.
- n(A ∪ B) = n(A) + n(B) − n(A ∩ B).

::w[venn] {"op": "or"} || Tap the buttons to shade ∩, ∪, A − B and the complement.

## Key ideas
- Check the brackets at every endpoint.
- Complement of x ≥ 2 is x < 2.

## See it move
::w[number-line] {"intervals": "(1,3]", "min": -2, "max": 5, "points": [-1]} || A ∩ B = (1, 3]: open at 1, closed at 3.


## Formulas
:::formula
$$n(A\cup B) = n(A) + n(B) - n(A\cap B)$$
Counting a union.

**When:** Survey-type questions.
:::

## Worked example
:::example A = (−1, 3], B = {x | x > 1}. Find A ∩ B and A ∪ B.
---
1. Overlap: 1 < x ≤ 3.
2. Union: everything after −1.

**Answer:** A ∩ B = (1, 3], A ∪ B = (−1, +∞)
:::

## Common mistakes
:::mistake
- Swapping ∩ and ∪.
- Wrong bracket at an endpoint.
:::

## No-calculator tricks
:::tip
- ∩ = AND, ∪ = OR.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 1, 3), 'en', $n$## Quick summary
- Add/subtract anything: the inequality keeps its direction.
- Multiply/divide by a NEGATIVE number: the sign flips.
- AM–GM: for a, b > 0, (a + b)/2 ≥ √(ab); x + k/x ≥ 2√k for x > 0.

::w[number-line] {"intervals": "(-inf,-2)", "min": -6, "max": 4} || x < −2: an open dot at −2 and everything to the left.

## Key ideas
- If 0 < a < b then 1/a > 1/b.
- a > b does not mean a² > b² (try −3 > −4).

## Formulas
:::formula
$$x + \frac{k}{x} \ge 2\sqrt{k}\ \ (x > 0)$$
AM–GM minimum.

**When:** 'Minimum value of …' questions.
:::

## Worked example
:::example Solve −2x + 3 > 7.
---
1. −2x > 4.
2. Divide by −2 and FLIP: x < −2.

**Answer:** x < −2
:::

## Common mistakes
:::mistake
- Not flipping after dividing by a negative.
- Using AM–GM when x can be negative.
:::

## No-calculator tricks
:::tip
- Minimum of x + 9/x (x > 0) is 6, at x = 3.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 1, 5), 'en', $n$## Quick summary
- (x − a)/(x − b) ≥ 0 has the same sign as (x − a)(x − b), but x ≠ b.
- Bring everything to one side first: (x − a)/(x − b) ≤ 1 → (b − a)/(x − b) ≤ 0.
- Sign chart: mark the zeros of the top and bottom, test one point per interval.

::w[function-plotter] {"fn": "(x-1)/(x+2)", "xmin": -6, "xmax": 4, "ymin": -5, "ymax": 5, "shade": "below0"} || The graph is below the axis between −2 (excluded, asymptote) and 1 (included).

## Key ideas
- Never multiply both sides by an expression whose sign you don't know.
- The zero of the denominator is ALWAYS excluded.

## Formulas
:::formula
$$\frac{f(x)}{g(x)} \ge 0 \iff f(x)g(x) \ge 0,\ g(x) \ne 0$$
Rational inequality.

**When:** Fraction inequalities.
:::

## Worked example
:::example Solve (x − 1)/(x + 2) ≤ 0.
---
1. Critical points 1 and −2.
2. Negative or zero between them; x ≠ −2.

**Answer:** (−2, 1]
:::

## Common mistakes
:::mistake
- Including the denominator's zero.
- Cross-multiplying.
:::

## No-calculator tricks
:::tip
- Between the critical points for ≤ 0 (when both factors are linear with positive x).
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 1, 6), 'en', $n$## Quick summary
- |x − a| < b ⇔ a − b < x < a + b (within b of a).
- |x − a| > b ⇔ x < a − b or x > a + b (farther than b).
- p ⇒ q: p is SUFFICIENT for q, q is NECESSARY for p. The smaller set implies the bigger one.

::w[number-line] {"intervals": "[1,5]", "min": -1, "max": 7, "points": [3]} || |x − 3| ≤ 2: everything within 2 of 3.

## Key ideas
- |x| is distance from 0.
- Check endpoints for ≤ / ≥.

## Formulas
:::formula
$$|x - a| < b \iff a - b < x < a + b$$
Absolute-value inequality.

**When:** Distance questions.
:::

## Worked example
:::example Solve |x − 3| ≤ 2.
---
1. −2 ≤ x − 3 ≤ 2.
2. 1 ≤ x ≤ 5.

**Answer:** [1, 5]
:::

## Common mistakes
:::mistake
- Writing 'outside' for < and 'inside' for >.
- Reversing sufficient/necessary.
:::

## No-calculator tricks
:::tip
- 'x > 2' is sufficient (not necessary) for 'x > 1'.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 1), 'en', $n$## Quick summary
- A function gives exactly one output for each input in its domain.
- Domain rules: inside √ ≥ 0, denominator ≠ 0, inside log > 0.
- Two functions are equal only if they have the same domain AND the same rule.

::w[function-plotter] {"fn": "sqrt(x+2)/(x-1)", "xmin": -3, "xmax": 5, "ymin": -6, "ymax": 6, "mark_roots": false} || Nothing left of −2; a break at x = 1.

## Key ideas
- Combine all the conditions (intersection).
- x²/x ≠ x as functions (x = 0 is missing on the left).

## Formulas
:::formula
$$\sqrt{u}: u \ge 0,\quad \frac{1}{u}: u \ne 0,\quad \log u: u > 0$$
Domain conditions.

**When:** Domain questions.
:::

## Worked example
:::example Domain of f(x) = √(x + 2)/(x − 1)?
---
1. x + 2 ≥ 0 → x ≥ −2.
2. x ≠ 1.

**Answer:** [−2, 1) ∪ (1, +∞)
:::

## Common mistakes
:::mistake
- Forgetting the denominator condition.
- Using > instead of ≥ under a root.
:::

## No-calculator tricks
:::tip
- Domain = where every piece of the formula makes sense.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 2), 'en', $n$## Quick summary
- Increasing: bigger x → bigger f(x). Decreasing: bigger x → smaller f(x).
- y = kx + b increases if k > 0. Quadratic y = ax² + bx + c (a > 0) decreases left of x = −b/(2a), increases right of it.
- aˣ and log_a x increase if a > 1, decrease if 0 < a < 1.

::w[function-plotter] {"fn": "x^2 - 4*x + 1", "xmin": -1, "xmax": 5, "ymin": -4, "ymax": 6, "mark_roots": false} || Down until x = 2, then up.

## Key ideas
- 1/x decreases on (0, +∞) and on (−∞, 0), but not on its whole domain.
- f′(x) > 0 ⇒ increasing (later topic).

## Formulas
:::formula
$$x_v = -\frac{b}{2a}$$
Vertex: where a parabola turns.

**When:** Monotonic intervals of quadratics.
:::

## Worked example
:::example Where is f(x) = x² − 4x + 1 increasing?
---
1. Vertex x = 4/2 = 2.
2. Opens up → increasing for x ≥ 2.

**Answer:** [2, +∞)
:::

## Common mistakes
:::mistake
- Treating (½)ˣ as increasing.
- Forgetting the vertex.
:::

## No-calculator tricks
:::tip
- Base < 1 flips the direction.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 3), 'en', $n$## Quick summary
- Even: f(−x) = f(x), symmetric about the y-axis (x², cos x, |x|).
- Odd: f(−x) = −f(x), symmetric about the origin (x³, sin x, 1/x); if defined at 0 then f(0) = 0.
- The domain must be symmetric about 0 for either to hold.

::w[function-plotter] {"fn": "x^3 - 3*x", "xmin": -3, "xmax": 3, "ymin": -5, "ymax": 5} || An odd function: turn the picture 180° about the origin and it looks the same.

## Key ideas
- odd × odd = even, odd × even = odd.
- Most functions are neither.

## Formulas
:::formula
$$f(-x) = f(x)\ \text{(even)},\quad f(-x) = -f(x)\ \text{(odd)}$$
Parity tests.

**When:** 'Which function is odd' questions.
:::

## Worked example
:::example f is odd and f(2) = 5. Find f(−2) + f(0).
---
1. f(−2) = −5.
2. f(0) = 0.

**Answer:** −5
:::

## Common mistakes
:::mistake
- Forgetting f(0) = 0.
- Calling x² + x even.
:::

## No-calculator tricks
:::tip
- Test with x = 1 and x = −1.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 4), 'en', $n$## Quick summary
- Power function y = xᵃ. a > 0: increasing on (0, +∞); a < 0: decreasing there.
- x^(1/2) = √x needs x ≥ 0; x^(−1) = 1/x needs x ≠ 0.
- Through (2, 8): 2ᵃ = 8 → a = 3.

::w[function-plotter] {"fn": "x^a", "a": 2, "xmin": 0, "xmax": 3, "ymin": 0, "ymax": 6, "mark_roots": false} || Drag a: positive a rises, negative a falls; every curve passes through (1, 1).

## Key ideas
- Even integer a → even function; odd integer a → odd function.
- All power functions pass through (1, 1).

## Formulas
:::formula
$$x^{-a} = \frac{1}{x^a},\quad x^{1/n} = \sqrt[n]{x}$$
Negative and fractional powers.

**When:** Simplifying.
:::

## Worked example
:::example Evaluate 16^(3/4).
---
1. ⁴√16 = 2.
2. 2³ = 8.

**Answer:** 8
:::

## Common mistakes
:::mistake
- Reading x⁻² as −x².
- Power before root with big numbers (harder, same answer).
:::

## No-calculator tricks
:::tip
- Root first keeps numbers small.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 5), 'en', $n$## Quick summary
- y = aˣ (a > 0, a ≠ 1): passes through (0, 1), always positive.
- a > 1 increasing; 0 < a < 1 decreasing.
- Solve aᶠ⁽ˣ⁾ = aᵍ⁽ˣ⁾ by setting f(x) = g(x); compare powers by writing them with the same base or comparing with 1.

::w[function-plotter] {"fn": "2^x", "fn2": "0.5^x", "xmin": -3, "xmax": 3, "ymin": 0, "ymax": 8, "mark_roots": false} || 2ˣ rises, (½)ˣ falls (orange); both pass through (0, 1).

## Key ideas
- (½)ˣ = 2⁻ˣ.
- aˣ > 1 when x > 0 and a > 1.

## Formulas
:::formula
$$a^{f(x)} = a^{g(x)} \iff f(x) = g(x)$$
Same base → equal powers.

**When:** Exponential equations.
:::

## Worked example
:::example Solve 3^(x + 1) = 27.
---
1. 27 = 3³.
2. x + 1 = 3 → x = 2.

**Answer:** 2
:::

## Common mistakes
:::mistake
- Treating a negative exponent as a negative value.
- Base < 1 reverses comparisons.
:::

## No-calculator tricks
:::tip
- Compare with 1: 2^0.3 > 1 > 0.3² > 0 > log₂0.3.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 6), 'en', $n$## Quick summary
- log_a N = x ⇔ aˣ = N (a > 0, a ≠ 1, N > 0).
- log(MN) = log M + log N, log(M/N) = log M − log N, log Mᵏ = k log M.
- Change of base: log_a b = log b / log a. log_a 1 = 0, log_a a = 1.

::w[function-plotter] {"fn": "log(2, x)", "xmin": 0.1, "xmax": 8, "ymin": -3, "ymax": 3} || y = log₂x: crosses at (1, 0), defined only for x > 0.

## Key ideas
- log(M + N) has NO rule.
- y = log_a x increases if a > 1; domain x > 0.

## Formulas
:::formula
$$\log_a MN = \log_a M + \log_a N,\quad \log_a b = \frac{\lg b}{\lg a}$$
Log rules.

**When:** Simplifying logs.
:::

## Worked example
:::example Evaluate log₂12 − log₂3 + log₃9.
---
1. log₂(12/3) = log₂4 = 2.
2. log₃9 = 2.

**Answer:** 4
:::

## Common mistakes
:::mistake
- log(a + b) = log a + log b.
- Forgetting the domain x > 0.
:::

## No-calculator tricks
:::tip
- lg 2 ≈ 0.301, lg 3 ≈ 0.477.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 10), 'en', $n$## Quick summary
- Arithmetic sequence: constant difference d. aₙ = a₁ + (n − 1)d.
- Sum: Sₙ = n(a₁ + aₙ)/2 = n[2a₁ + (n − 1)d]/2.
- Middle-term trick: if p + q = r + s then a_p + a_q = a_r + a_s; S₂ₖ₋₁ = (2k − 1)·aₖ.

::w[sequence-bars] {"kind": "arithmetic", "a1": 2, "d": 3, "n": 8} || Equal steps: each bar is 3 taller than the one before.

## Key ideas
- Count terms: from a₁ to aₙ there are n − 1 steps.
- Three terms in AP: a − d, a, a + d.

## Formulas
:::formula
$$a_n = a_1 + (n-1)d,\quad S_n = \frac{n(a_1 + a_n)}{2}$$
AP formulas.

**When:** Terms and sums.
:::

## Worked example
:::example a₃ + a₉ = 20. Find S₁₁.
---
1. a₁ + a₁₁ = a₃ + a₉ = 20.
2. S₁₁ = 11 × 20 / 2 = 110.

**Answer:** 110
:::

## Common mistakes
:::mistake
- Using nd instead of (n − 1)d.
- Forgetting the ½ in Sₙ.
:::

## No-calculator tricks
:::tip
- Sum of 1 to n = n(n + 1)/2.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 11), 'en', $n$## Quick summary
- Geometric sequence: constant ratio q. aₙ = a₁qⁿ⁻¹.
- Sum: Sₙ = a₁(1 − qⁿ)/(1 − q) for q ≠ 1.
- Infinite sum (|q| < 1): S = a₁/(1 − q).

::w[sequence-bars] {"kind": "geometric", "a1": 1, "d": 2, "n": 7} || Each bar is double the previous one — growth speeds up.

## Key ideas
- q from two terms: a₄/a₁ = q³.
- With all terms positive, q > 0.

## Formulas
:::formula
$$a_n = a_1 q^{n-1},\quad S_n = \frac{a_1(1-q^n)}{1-q}$$
GP formulas.

**When:** Terms and sums.
:::

## Worked example
:::example a₁ = 2, a₄ = 54. Find q and S₄.
---
1. q³ = 54/2 = 27 → q = 3.
2. S₄ = 2(1 − 81)/(1 − 3) = 80.

**Answer:** q = 3, S₄ = 80
:::

## Common mistakes
:::mistake
- q = a₄/a₁ without the cube root.
- Using qⁿ in aₙ (it is qⁿ⁻¹).
:::

## No-calculator tricks
:::tip
- 1 + ½ + ¼ + … = 2.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 12), 'en', $n$## Quick summary
- The derivative f′(x₀) is the slope of the tangent to y = f(x) at x₀ (instantaneous rate of change).
- (xⁿ)′ = nxⁿ⁻¹, (c)′ = 0, (kf)′ = kf′, (f ± g)′ = f′ ± g′.
- Velocity = derivative of displacement; acceleration = derivative of velocity.

::w[function-plotter] {"fn": "x^3 - 2*x", "xmin": -2.5, "xmax": 2.5, "ymin": -6, "ymax": 6, "tangent_at": 1} || The orange tangent at x = 1 has slope f′(1) = 1.

## Key ideas
- Find f′ first, THEN substitute x₀.
- f′ > 0: the graph rises there.

## Formulas
:::formula
$$f'(x_0) = \lim_{h\to0}\frac{f(x_0+h)-f(x_0)}{h}$$
Definition of the derivative.

**When:** Meaning of slope.
:::

## Worked example
:::example Slope of y = x³ − 2x at x = 2?
---
1. y′ = 3x² − 2.
2. At x = 2: 12 − 2 = 10.

**Answer:** 10
:::

## Common mistakes
:::mistake
- Substituting into y instead of y′.
- Forgetting that a constant's derivative is 0.
:::

## No-calculator tricks
:::tip
- (x²)′ = 2x, (x³)′ = 3x².
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 13), 'en', $n$## Quick summary
- Tangent at (x₀, y₀): y − y₀ = f′(x₀)(x − x₀).
- f′ > 0 → increasing; f′ < 0 → decreasing; f′ = 0 at turning points (max/min).
- Product: (uv)′ = u′v + uv′; quotient: (u/v)′ = (u′v − uv′)/v².

::w[function-plotter] {"fn": "x^3 - 3*x", "xmin": -2.5, "xmax": 2.5, "ymin": -4, "ymax": 4, "tangent_at": -1} || At x = −1 the tangent is flat (slope 0): a maximum.

## Key ideas
- Sign chart of f′ gives the monotonic intervals.
- Max when f′ changes + → −, min when − → +.

## Formulas
:::formula
$$y - y_0 = f'(x_0)(x - x_0)$$
Tangent line.

**When:** Tangent-equation questions.
:::

## Worked example
:::example Where is f(x) = x³ − 3x decreasing?
---
1. f′ = 3x² − 3 = 3(x − 1)(x + 1).
2. f′ < 0 for −1 < x < 1.

**Answer:** (−1, 1)
:::

## Common mistakes
:::mistake
- Using f(x₀) as the slope.
- Forgetting to check the sign change at f′ = 0.
:::

## No-calculator tricks
:::tip
- Cubic x³ − 3x: max at x = −1 (value 2), min at x = 1 (value −2).
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 2, 14), 'en', $n$## Quick summary
- f⁻¹ undoes f: if f(a) = b then f⁻¹(b) = a.
- To find f⁻¹: write y = f(x), solve for x, then swap the letters.
- The graphs of f and f⁻¹ are mirror images in y = x; domain and range swap.

::w[function-plotter] {"fn": "2*x + 3", "fn2": "(x - 3)/2", "xmin": -6, "xmax": 8, "ymin": -6, "ymax": 8, "mark_roots": false} || f and f⁻¹ (orange) mirror each other in the line y = x.

## Key ideas
- f⁻¹ is not 1/f.
- Only one-to-one functions have inverses.

## Formulas
:::formula
$$f(f^{-1}(x)) = x$$
Inverse undoes the function.

**When:** Checking an inverse.
:::

## Worked example
:::example f(x) = 2x + 3. Find f⁻¹(x) and f⁻¹(7).
---
1. y = 2x + 3 → x = (y − 3)/2.
2. f⁻¹(x) = (x − 3)/2, f⁻¹(7) = 2.

**Answer:** f⁻¹(7) = 2
:::

## Common mistakes
:::mistake
- Computing 1/f(7).
- Forgetting to swap x and y.
:::

## No-calculator tricks
:::tip
- The inverse of 2ˣ is log₂x.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 1), 'en', $n$## Quick summary
- Distance: √((x₂ − x₁)² + (y₂ − y₁)²); midpoint: average the coordinates.
- Slope k = (y₂ − y₁)/(x₂ − x₁) = tan(inclination). Line: y − y₁ = k(x − x₁) or Ax + By + C = 0.
- Parallel: equal slopes; perpendicular: k₁k₂ = −1. Point–line distance |Ax₀ + By₀ + C|/√(A² + B²).

::w[function-plotter] {"fn": "2*x - 1", "fn2": "-x/2 + 4", "xmin": -2, "xmax": 6, "ymin": -3, "ymax": 7, "mark_roots": false} || Slopes 2 and −½ multiply to −1: the lines are perpendicular.

## Key ideas
- Vertical lines have no slope (x = c).
- Intercept form: x/a + y/b = 1.

## Formulas
:::formula
$$d = \frac{|Ax_0 + By_0 + C|}{\sqrt{A^2 + B^2}}$$
Point–line distance.

**When:** Distance to a line.
:::

## Worked example
:::example Distance from (1, 2) to 3x + 4y − 1 = 0?
---
1. |3 + 8 − 1| = 10.
2. ÷ √(9 + 16) = 5 → 2.

**Answer:** 2
:::

## Common mistakes
:::mistake
- Forgetting the square root in the distance formula.
- Perpendicular slope k instead of −1/k.
:::

## No-calculator tricks
:::tip
- 3-4-5 pattern in coordinates gives whole distances.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 2), 'en', $n$## Quick summary
- Circle with centre (a, b) and radius r: (x − a)² + (y − b)² = r².
- General form x² + y² + Dx + Ey + F = 0: centre (−D/2, −E/2), r² = D²/4 + E²/4 − F.
- Line vs circle: d (centre to line) < r secant, = r tangent, > r no contact.

::w[conic] {"type": "ellipse", "a": 4, "b": 4} || An ellipse with a = b is a circle: both foci sit at the centre.

## Key ideas
- Complete the square to find the centre.
- A tangent is perpendicular to the radius at the point of contact.

## Formulas
:::formula
$$(x-a)^2 + (y-b)^2 = r^2$$
Circle equation.

**When:** Centre and radius.
:::

## Worked example
:::example Centre and radius of x² + y² − 4x + 6y − 3 = 0?
---
1. (x − 2)² + (y + 3)² = 3 + 4 + 9 = 16.
2. Centre (2, −3), r = 4.

**Answer:** (2, −3), 4
:::

## Common mistakes
:::mistake
- Giving r² as r.
- Sign of the centre.
:::

## No-calculator tricks
:::tip
- Centre = (−half of x-coefficient, −half of y-coefficient).
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 3), 'en', $n$## Quick summary
- Ellipse x²/a² + y²/b² = 1 (a > b): foci (±c, 0), c² = a² − b².
- Major axis 2a, minor axis 2b; eccentricity e = c/a (0 < e < 1).
- If the bigger denominator is under y², the ellipse is tall and the foci are on the y-axis.

::w[conic] {"type": "ellipse", "a": 5, "b": 3} || Drag b: the foci (orange) move apart as the ellipse flattens.

## Key ideas
- Sum of distances from any point to the two foci = 2a.
- e close to 0: nearly a circle.

## Formulas
:::formula
$$c^2 = a^2 - b^2,\quad e = \frac{c}{a}$$
Ellipse facts.

**When:** Foci and eccentricity.
:::

## Worked example
:::example Foci and e of x²/25 + y²/16 = 1?
---
1. c² = 25 − 16 = 9 → c = 3.
2. Foci (±3, 0), e = 3/5.

**Answer:** (±3, 0), 3/5
:::

## Common mistakes
:::mistake
- Using c² = a² + b² (that is the hyperbola).
- Putting the foci on the wrong axis.
:::

## No-calculator tricks
:::tip
- Triples: (5, 4, 3), (13, 12, 5), (10, 6, 8) give whole c.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 4), 'en', $n$## Quick summary
- Hyperbola x²/a² − y²/b² = 1: foci (±c, 0), c² = a² + b², e = c/a > 1.
- Asymptotes: y = ±(b/a)x.
- If the minus sign is on x², it opens up and down.

::w[conic] {"type": "hyperbola", "a": 3, "b": 4} || The curve hugs the dashed asymptotes y = ±(b/a)x.

## Key ideas
- x² − y² = 1: a = b = 1, c = √2, asymptotes y = ±x.
- The difference of distances to the foci = 2a.

## Formulas
:::formula
$$c^2 = a^2 + b^2,\quad y = \pm\frac{b}{a}x$$
Hyperbola facts.

**When:** Foci and asymptotes.
:::

## Worked example
:::example Asymptotes and e of x²/9 − y²/16 = 1?
---
1. b/a = 4/3 → y = ±(4/3)x.
2. c = 5, e = 5/3.

**Answer:** y = ±4x/3, e = 5/3
:::

## Common mistakes
:::mistake
- Asymptote slope a/b.
- c² = a² − b² as for an ellipse.
:::

## No-calculator tricks
:::tip
- Equal a and b → e = √2.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 5), 'en', $n$## Quick summary
- Parabola y² = 4ax: vertex (0, 0), focus (a, 0), directrix x = −a.
- Every point is equally far from the focus and the directrix.
- Also written y² = 2px: focus (p/2, 0).

::w[conic] {"type": "parabola", "a": 8} || y² = 8x: focus (2, 0) and the dashed directrix x = −2.

## Key ideas
- x² = 4ay opens upward: focus (0, a), directrix y = −a.
- Focal chord length through two points: x₁ + x₂ + 2a (for y² = 4ax).

## Formulas
:::formula
$$y^2 = 4ax:\ F(a, 0),\ x = -a$$
Parabola facts.

**When:** Focus and directrix.
:::

## Worked example
:::example Focus and directrix of y² = 8x?
---
1. 4a = 8 → a = 2.
2. Focus (2, 0), directrix x = −2.

**Answer:** (2, 0), x = −2
:::

## Common mistakes
:::mistake
- Focus at (4a, 0) or (2a, 0).
- Directrix sign.
:::

## No-calculator tricks
:::tip
- Coefficient ÷ 4 = a.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 6), 'en', $n$## Quick summary
- a = (x₁, y₁), b = (x₂, y₂): a ± b by components, |a| = √(x₁² + y₁²).
- Dot product a·b = x₁x₂ + y₁y₂ = |a||b|cos θ.
- Perpendicular ⇔ a·b = 0; parallel ⇔ x₁y₂ − x₂y₁ = 0. Midpoint M of AB: OM = ½(OA + OB).

::w[vector-2d] {"ax": 3, "ay": 4, "bx": 4, "by": -3, "op": "add"} || A·B = 0: the vectors are at right angles.

## Key ideas
- cos θ = a·b/(|a||b|).
- Projection of a on b = a·b/|b|.

## Formulas
:::formula
$$\vec a\cdot\vec b = x_1x_2 + y_1y_2 = |\vec a||\vec b|\cos\theta$$
Dot product.

**When:** Angles, perpendicularity.
:::

## Worked example
:::example a = (2, 1), b = (3, m), a ⟂ b. Find m.
---
1. 2·3 + 1·m = 0.
2. m = −6.

**Answer:** −6
:::

## Common mistakes
:::mistake
- Using the parallel condition for perpendicular.
- OB − OA for the midpoint (that is AB).
:::

## No-calculator tricks
:::tip
- (3, 4)·(4, −3) = 0: swap and change one sign for a perpendicular vector.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 7), 'en', $n$## Quick summary
- i² = −1; powers of i repeat every 4: i, −1, −i, 1.
- (a + bi)(c + di) = (ac − bd) + (ad + bc)i. Conjugate of a + bi is a − bi.
- Divide by multiplying top and bottom by the conjugate of the denominator. |a + bi| = √(a² + b²).

::w[vector-2d] {"ax": 3, "ay": 4, "bx": 0, "by": 0, "op": "components"} || 3 + 4i as a point/arrow: |z| = 5.

## Key ideas
- z·z̄ = |z|².
- a + bi = c + di ⇔ a = c and b = d.

## Formulas
:::formula
$$\frac{a+bi}{c+di} = \frac{(a+bi)(c-di)}{c^2 + d^2}$$
Division.

**When:** Quotients.
:::

## Worked example
:::example Compute (1 + 2i)(3 − i).
---
1. 3 − i + 6i − 2i².
2. = 3 + 5i + 2 = 5 + 5i.

**Answer:** 5 + 5i
:::

## Common mistakes
:::mistake
- Taking i² = 1.
- Wrong sign in the conjugate.
:::

## No-calculator tricks
:::tip
- i^n: use the remainder of n ÷ 4.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 8), 'en', $n$## Quick summary
- Points (x, y, z); distance √(Δx² + Δy² + Δz²); midpoint by averaging.
- Cube of side a: face diagonal a√2, space diagonal a√3.

## Key ideas
- The point (a, b, c) projects onto the xy-plane at (a, b, 0).
- Distance from the origin: √(x² + y² + z²).

## Formulas
:::formula
$$d = \sqrt{(x_2-x_1)^2 + (y_2-y_1)^2 + (z_2-z_1)^2}$$
3-D distance.

**When:** Distances in space.
:::

## Worked example
:::example Distance between (1, 2, 3) and (3, 3, 5)?
---
1. Δ = (2, 1, 2).
2. √(4 + 1 + 4) = 3.

**Answer:** 3
:::

## Common mistakes
:::mistake
- Forgetting the z-term.
:::

## No-calculator tricks
:::tip
- (1, 2, 2) → 3, (2, 3, 6) → 7, (2, 6, 9) → 11.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 3, 9), 'en', $n$## Quick summary
- Prism/cylinder: V = base area × height; cylinder V = πr²h, curved area 2πrh.
- Pyramid/cone: V = ⅓ × base area × height; cone curved area πrl (l = slant height).
- Sphere: V = ⁴⁄₃πr³, surface 4πr². Scale lengths by k → areas k², volumes k³.

## Key ideas
- Use the radius, not the diameter.
- Cone slant height l = √(r² + h²).

## Formulas
:::formula
$$V_{\text{cone}} = \tfrac13\pi r^2h,\quad V_{\text{sphere}} = \tfrac43\pi r^3$$
Volumes.

**When:** Solid questions.
:::

## Worked example
:::example A cone has r = 3, h = 4. Find its volume and slant height.
---
1. V = ⅓π·9·4 = 12π.
2. l = √(9 + 16) = 5.

**Answer:** 12π, 5
:::

## Common mistakes
:::mistake
- Diameter used as radius.
- Forgetting the ⅓ for cones.
:::

## No-calculator tricks
:::tip
- Doubling r of a sphere multiplies the volume by 8.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 4, 1), 'en', $n$## Quick summary
- Multiplication principle: m ways then n ways → mn ways.
- Arrangements (order matters): P(n, r) = n!/(n − r)!. Selections (order doesn't): C(n, r) = n!/(r!(n − r)!).
- C(n, r) = C(n, n − r).

## Key ideas
- Ask: does swapping two chosen items give a new outcome? Yes → P, no → C.
- 'At least one' → total − none.

## Formulas
:::formula
$$P(n,r) = \frac{n!}{(n-r)!},\quad C(n,r) = \frac{n!}{r!(n-r)!}$$
Permutations and combinations.

**When:** Counting.
:::

## Worked example
:::example Choose a team of 3 from 7 students.
---
1. Order doesn't matter: C(7, 3).
2. = 7·6·5/6 = 35.

**Answer:** 35
:::

## Common mistakes
:::mistake
- Using P when order doesn't matter.
- Allowing the same person twice.
:::

## No-calculator tricks
:::tip
- C(n, 2) = n(n − 1)/2.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 4, 2), 'en', $n$## Quick summary
- Classical probability = favourable outcomes / total equally likely outcomes.
- P(not A) = 1 − P(A). Two dice: 36 ordered outcomes.
- Without replacement, the second draw has one fewer item.

::w[sequence-bars] {"kind": "arithmetic", "a1": 1, "d": 1, "n": 6} || Ways to make the sums 2 to 7 with two dice: 1, 2, 3, 4, 5, 6 (then 5, 4, 3, 2, 1 for 8 to 12).

## Key ideas
- 'At least' questions: use the complement.
- Count ordered pairs for dice.

## Formulas
:::formula
$$P(A) = \frac{n(A)}{n(\Omega)}$$
Classical probability.

**When:** Simple probability.
:::

## Worked example
:::example Two dice: P(sum = 8)?
---
1. (2,6), (3,5), (4,4), (5,3), (6,2): 5 outcomes.
2. 5/36.

**Answer:** 5/36
:::

## Common mistakes
:::mistake
- Treating the 11 sums as equally likely.
- Forgetting the complement shortcut.
:::

## No-calculator tricks
:::tip
- Sum 7 is most likely: 6/36 = 1/6.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 4, 3), 'en', $n$## Quick summary
- Mean = sum / n. Variance s² = mean of the squared deviations from the mean; standard deviation s = √(s²).
- Adding c to every value: mean + c, variance unchanged. Multiplying by k: mean × k, variance × k².
- Median: middle value of the sorted data; mode: most frequent.

::w[sequence-bars] {"kind": "arithmetic", "a1": 2, "d": 2, "n": 5} || Data 2, 4, 6, 8, 10: spread evenly around the mean 6.

## Key ideas
- Variance measures spread, not size.
- Check: deviations from the mean always add to 0.

## Formulas
:::formula
$$s^2 = \frac1n\sum (x_i - \bar x)^2$$
Variance.

**When:** Spread questions.
:::

## Worked example
:::example Variance of 2, 4, 6, 8, 10?
---
1. Mean 6; deviations −4, −2, 0, 2, 4.
2. Squares 16, 4, 0, 4, 16 → 40/5 = 8.

**Answer:** 8
:::

## Common mistakes
:::mistake
- Forgetting to square.
- Giving s instead of s².
:::

## No-calculator tricks
:::tip
- Var(aX + b) = a²·Var(X).
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_math', 4, 4), 'en', $n$## Quick summary
- X ~ N(μ, σ²): bell curve symmetric about μ; P(X < μ) = 0.5.
- Symmetry: P(X > μ + a) = P(X < μ − a).
- About 68% within μ ± σ, 95% within μ ± 2σ.

::w[function-plotter] {"fn": "exp(-(x-2)^2/2)", "xmin": -2, "xmax": 6, "ymin": 0, "ymax": 1.2, "mark_roots": false} || A normal curve centred at μ = 2: the two tails beyond 0 and 4 are equal.

## Key ideas
- The second parameter is the VARIANCE σ².
- Bigger σ → wider, flatter curve.

## Formulas
:::formula
$$P(X > \mu + a) = P(X < \mu - a)$$
Symmetry of the normal curve.

**When:** Normal-distribution questions.
:::

## Worked example
:::example X ~ N(2, σ²), P(X > 4) = 0.2. Find P(0 < X < 4).
---
1. P(X < 0) = 0.2 by symmetry.
2. 1 − 0.2 − 0.2 = 0.6.

**Answer:** 0.6
:::

## Common mistakes
:::mistake
- Reading σ² as σ.
- Forgetting the curve is symmetric.
:::

## No-calculator tricks
:::tip
- Two equal tails: middle = 1 − 2 × tail.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body, updated_at = now();
