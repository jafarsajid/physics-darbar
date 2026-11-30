-- CSCA: lessons now carry their interactive figures (::w widgets), and engine items keep their solution figures.
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
update topic_notes set body = $j$## Quick summary
- In a right-angled triangle the longest side, across from the right angle, is the hypotenuse. Looking from an angle θ, the side across from θ is the opposite (perpendicular) and the side next to θ is the adjacent (base).
- Pythagoras: hypotenuse² = base² + perpendicular². Learn the triples 3-4-5, 5-12-13, 8-15-17, 7-24-25 and their multiples (6-8-10).
- sin (sine) θ = opposite/hypotenuse, cos (cosine) θ = adjacent/hypotenuse, tan (tangent) θ = opposite/adjacent — SOH CAH TOA: Sine = Opposite ÷ Hypotenuse, Cosine = Adjacent ÷ Hypotenuse, Tangent = Opposite ÷ Adjacent. Also tan θ = sin θ ÷ cos θ.
- Their upside-downs: cosec (cosecant) θ = 1/sin θ, sec (secant) θ = 1/cos θ, cot (cotangent) θ = 1/tan θ. Some books and calculators write cosec as csc — same thing.
- Special angles: sin 30° = 1/2, sin 45° = √2/2, sin 60° = √3/2 (cos goes the other way); tan 30° = √3/3, tan 45° = 1, tan 60° = √3.

::w[right-triangle] {"angle": 37, "hyp": 5, "show": "ratios"} || The 3-4-5 triangle: sin θ = 3/5, cos θ = 4/5, tan θ = 3/4 (θ ≈ 37°).

## Key ideas
- Given one ratio, draw the triangle. sin θ = 3/5 → opposite 3, hypotenuse 5, so the adjacent is 4 → cos θ = 4/5, tan θ = 3/4.
- The ratios do not depend on the size: 3-4-5 and 6-8-10 give the same sin, cos and tan.
- The three angles add to 180°. With the 90° angle, the other two add to 90°, so sin θ = cos(90° − θ).
- For an acute angle sin and cos are between 0 and 1. tan can be any positive number and grows fast near 90°: tan 60° ≈ 1.73, tan 80° ≈ 5.7, tan 90° is undefined (∞).
- Back from a ratio to the angle: sin θ = √3/2 → θ = sin⁻¹(√3/2) = 60°.
- Physics also uses the 3-4-5 triangle as sin 37° ≈ 3/5, cos 37° ≈ 4/5, tan 37° ≈ 3/4.

## See it move
::w[right-triangle] {"angle": 37, "hyp": 5, "show": "pythagoras"} || Pythagoras: 3² + 4² = 9 + 16 = 25 = 5².


## Formulas
:::formula
$$c^2 = a^2 + b^2$$
Pythagoras: the square on the hypotenuse equals the two other squares added (hyp² = base² + perp²).
- $c$: hypotenuse (across from the right angle, the longest side)
- $a, b$: the two shorter sides (legs): the base and the perpendicular

**When:** Any right-angled triangle where you know two sides and want the third.
:::
:::formula
$$\sin\theta = \frac{\text{opp}}{\text{hyp}},\quad \cos\theta = \frac{\text{adj}}{\text{hyp}},\quad \tan\theta = \frac{\text{opp}}{\text{adj}}$$
SOH CAH TOA: each ratio compares two sides, looked at from the angle θ.
- $\sin, \cos, \tan$: sine, cosine, tangent
- $\theta$: theta: the angle you look from
- $opp$: opposite (also called the perpendicular): the side across from θ
- $adj$: adjacent (also called the base): the side next to θ that is not the hypotenuse
- $hyp$: hypotenuse: the longest side, across from the right angle

**When:** Find a ratio from the sides, or a side from a ratio and one other side.
:::
:::formula
$$\operatorname{cosec}\theta = \frac{1}{\sin\theta} = \frac{\text{hyp}}{\text{opp}},\quad \sec\theta = \frac{1}{\cos\theta},\quad \cot\theta = \frac{1}{\tan\theta}$$
The three reciprocal ratios: turn sin, cos and tan upside down.
- $\operatorname{cosec}\theta$: cosecant θ = hypotenuse ÷ opposite (some books write csc θ)
- $\sec\theta$: secant θ = hypotenuse ÷ adjacent
- $\cot\theta$: cotangent θ = adjacent ÷ opposite

**When:** A question gives sec, cosec or cot: flip it to cos, sin or tan, then draw the triangle.
:::
:::formula
$$\sin 30^\circ = \tfrac12,\ \sin 45^\circ = \tfrac{\sqrt2}{2},\ \sin 60^\circ = \tfrac{\sqrt3}{2};\quad \tan 30^\circ = \tfrac{\sqrt3}{3},\ \tan 45^\circ = 1,\ \tan 60^\circ = \sqrt3$$
The special angles. cos is the same list backwards: cos 30° = √3/2, cos 45° = √2/2, cos 60° = 1/2.
- $30^\circ, 60^\circ$: half of an equilateral triangle (sides 1, √3, 2)
- $45^\circ$: half of a square (sides 1, 1, √2)

**When:** Whenever 30°, 45° or 60° (π/6, π/4, π/3) appears — no calculator needed.
:::

## Worked example
:::example $\sec\theta = \frac{8}{3}$ and θ is acute. Find $\tan\theta$.
---
1. $\sec\theta = \frac{\text{hyp}}{\text{adj}} = \frac{8}{3}$: draw a triangle with hypotenuse 8 and adjacent side 3.
2. Pythagoras: opposite $= \sqrt{8^2 - 3^2} = \sqrt{64 - 9} = \sqrt{55}$.
3. $\tan\theta = \frac{\text{opp}}{\text{adj}} = \frac{\sqrt{55}}{3}$.

**Answer:** $\frac{\sqrt{55}}{3}$
:::

## Common mistakes
:::mistake
- Mixing up opposite and adjacent: they depend on which angle you look from.
- Putting the hypotenuse into tan: tan θ = opp/adj has no hypotenuse in it.
- Pairing sec with sin: sec θ = 1/cos θ, cosec θ = 1/sin θ.
- Taking 3 or 4 as the hypotenuse of a 3-4-5 triangle: the hypotenuse is always the longest side.
- sin 30° = 1/2 but cos 30° = √3/2: the list turns round between sin and cos.
:::

## No-calculator tricks
:::tip
- Spot multiples of triples: 6-8-10 = 2 × (3-4-5), 9-12-15 = 3 × (3-4-5), 10-24-26 = 2 × (5-12-13).
- Hand trick: sin 0°, 30°, 45°, 60°, 90° = √0/2, √1/2, √2/2, √3/2, √4/2.
- √2 ≈ 1.41, √3 ≈ 1.73.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_math', 0, 7);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(a/b)}", "hyp": "{c}", "show": "pythagoras"}, "caption": "{a}² + {b}² = {=a*a+b*b} = {c}²."}$j$::jsonb) where id = 'M0.7.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(a/b)}", "hyp": "{c}", "show": "ratios"}, "caption": "Opposite {a}, adjacent {b}, hypotenuse {c}: the hypotenuse is always the longest side, across from the right angle."}$j$::jsonb) where id = 'M0.7.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(a/b)}", "hyp": "{=m*c}", "show": "ratios"}, "caption": "The {a}-{b}-{c} triangle made {m} times bigger: sides {=m*a}, {=m*b}, {=m*c}. The ratios stay the same."}$j$::jsonb) where id = 'M0.7.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(a/b)}", "hyp": "{c}", "show": "ratios"}, "caption": "Opposite {a}, adjacent {b}, hypotenuse {c}: the hypotenuse is always the longest side, across from the right angle."}$j$::jsonb) where id = 'M0.7.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=acos(d/h)}", "hyp": "{h}", "show": "ratios"}, "caption": "Hypotenuse {h}, adjacent {d}: the opposite side is √({h}² − {d}²) = √{=h*h-d*d}."}$j$::jsonb) where id = 'M0.7.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{A}", "hyp": 2, "show": "ratios"}, "caption": "A right-angled triangle with θ = {A}° and hypotenuse 2."}$j$::jsonb) where id = 'M0.7.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{A}", "hyp": "{H}", "show": "ratios"}, "caption": "Ladder {H} m at {A}°: up the wall {H} sin {A}°, along the ground {H} cos {A}°."}$j$::jsonb) where id = 'M0.7.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{A}", "hyp": 2, "show": "ratios"}, "caption": "θ = {A}°."}$j$::jsonb) where id = 'M0.7.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{A}", "hyp": 2, "show": "ratios"}, "caption": "α = {A}°: sin α = {=sin(A)|exact}, cos α = {=cos(A)|exact}, tan α = {=tan(A)|exact}."}$j$::jsonb) where id = 'M0.7.t101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": 37, "hyp": 5, "show": "ratios"}, "caption": "Opposite, adjacent, hypotenuse — seen from θ."}$j$::jsonb) where id = 'M0.7.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": 80, "hyp": 5, "show": "ratios"}, "caption": "At 80° the adjacent side is tiny, so tan = opposite ÷ adjacent is big."}$j$::jsonb) where id = 'M0.7.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": 37, "hyp": 5, "show": "ratios"}, "caption": "Opposite, adjacent, hypotenuse — seen from θ."}$j$::jsonb) where id = 'M0.7.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": 35, "hyp": 5, "show": "ratios"}, "caption": "The two acute angles add up to 90°."}$j$::jsonb) where id = 'M0.7.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": 37, "hyp": 5, "show": "ratios"}, "caption": "Opposite, adjacent, hypotenuse — seen from θ."}$j$::jsonb) where id = 'M0.7.sp001';
update topic_notes set body = $j$## Quick summary
- A quadratic inequality asks WHERE a parabola y = ax² + bx + c is above (> 0) or below (< 0) the x-axis.
- Step 1: move everything to one side and make the x² coefficient positive (multiply by −1 and FLIP the sign if needed).
- Step 2: find the roots (factorise, or use the formula).
- Step 3: an upward parabola is below the axis BETWEEN its roots and above it OUTSIDE its roots.
- Strict signs (<, >) give round brackets ( ); signs with 'or equal' (≤, ≥) include the roots with square brackets [ ].

::w[function-plotter] {"fn": "x^2 - 5*x + 6", "shade": "below0", "mark_roots": true, "xmin": -2, "xmax": 7, "ymin": -3, "ymax": 8} || x² − 5x + 6 < 0: the curve is below the axis only between the roots 2 and 3 → (2, 3).

## Key ideas
- '< 0' with a > 0 → between the roots: (x₁, x₂).
- '> 0' with a > 0 → outside the roots: (−∞, x₁) ∪ (x₂, +∞).
- If the parabola never touches the axis (Δ < 0) and a > 0, it is ALWAYS above: '> 0' is true for every x, '< 0' has no solution (∅).
- If Δ = 0 the parabola just touches the axis at one point: (x − r)² ≥ 0 is always true, (x − r)² < 0 never is.

## See it move
::w[number-line] {"intervals": "(-inf,2]U[3,inf)", "min": -3, "max": 8} || x² − 5x + 6 ≥ 0: outside the roots, roots INCLUDED (filled dots, square brackets).


## Formulas
:::formula
$$ax^2 + bx + c = a(x - x_1)(x - x_2)$$
Writing the quadratic as a product of its root factors shows where it changes sign.
- $x_1, x_2$: the roots (where the parabola meets the x-axis)
- $a$: the x² coefficient: a > 0 opens upward

**When:** Whenever the quadratic factorises nicely.
:::
:::formula
$$\Delta = b^2 - 4ac$$
The discriminant: Δ > 0 → two roots, Δ = 0 → one touching root, Δ < 0 → no real roots.
- $\Delta$: discriminant
- $a, b, c$: coefficients of ax² + bx + c

**When:** To decide whether the parabola crosses the axis at all (questions like 'holds for all real x').
:::
:::formula
$$x_1 + x_2 = -\frac{b}{a},\quad x_1 x_2 = \frac{c}{a}$$
Vieta: the roots add to −b/a and multiply to c/a — a fast way to guess the factors.
- $x_1 + x_2$: sum of roots
- $x_1 x_2$: product of roots

**When:** Factorising x² − 5x + 6: look for two numbers that add to 5 and multiply to 6 (2 and 3).
:::

## Worked example
:::example Solve $-x^2 + 2x + 8 > 0$.
---
1. Make the x² coefficient positive: multiply by −1 and FLIP the sign → $x^2 - 2x - 8 < 0$.
2. Factorise: two numbers that multiply to −8 and add to −2 are −4 and 2 → $(x - 4)(x + 2) < 0$.
3. Roots: $x = -2$ and $x = 4$. Upward parabola, '< 0' → between the roots.
4. Solution set: $(-2, 4)$.

**Answer:** $(-2, 4)$
:::

## Common mistakes
:::mistake
- Forgetting to flip the inequality when multiplying by a negative number.
- Giving 'outside the roots' when the question is '< 0' (or the other way round).
- Using [ ] for strict inequalities (or ( ) for ≤ / ≥).
- Sign error in the roots: (x − 2)(x + 3) has roots 2 and −3, not −2 and 3.
:::

## No-calculator tricks
:::tip
- For x² − sx + m, find two numbers with sum s and product m.
- Check one test point between the roots (e.g. x = 0 if 0 is between them): its sign tells you which side is which.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_math', 1, 4);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - ({s})*x + ({m})", "shade": "below0", "mark_roots": true, "xmin": -8, "xmax": 8, "ymin": -8, "ymax": 10}, "caption": "The part of the curve under the x-axis lies between $x = {p}$ and $x = {q}$."}$j$::jsonb) where id = 'M1.4.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - ({s})*x + ({m})", "shade": "above0", "closed_ends": true, "mark_roots": true, "xmin": -9, "xmax": 10, "ymin": -10, "ymax": 12}, "caption": "Shaded on the x-axis: x ≤ {p} or x ≥ {q} (filled dots = roots included)."}$j$::jsonb) where id = 'M1.4.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "-x^2 + ({s})*x - ({m})", "shade": "above0", "mark_roots": true, "xmin": -8, "xmax": 10, "ymin": -12, "ymax": 10}, "caption": "The downward parabola is above the x-axis only between {p} and {q}."}$j$::jsonb) where id = 'M1.4.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - 2*k*x + {c}", "k": "{=r-1}", "mark_roots": true, "xmin": -10, "xmax": 10, "ymin": -10, "ymax": 40}, "caption": "With k = {=r-1} (inside the range) the parabola never reaches the axis. At k = {r} it would touch it."}$j$::jsonb) where id = 'M1.4.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - ({s})*x + ({m})", "shade": "below0", "mark_roots": true, "xmin": -8, "xmax": 12, "ymin": -18, "ymax": 10}, "caption": "Integers inside ({p}, {q}): there are {count} of them."}$j$::jsonb) where id = 'M1.4.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "{a}*x^2 + ({b})*x + ({c})", "mark_roots": true, "xmin": -8, "xmax": 8, "ymin": -12, "ymax": 14}, "caption": "Δ decides how often the parabola meets the x-axis"}$j$::jsonb) where id = 'M1.4.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "{a}*x^2 + ({b})*x + ({c})", "mark_roots": true, "xmin": -8, "xmax": 8, "ymin": -12, "ymax": 14}, "caption": "The roots are where the curve meets the x-axis"}$j$::jsonb) where id = 'M1.4.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - ({=2*r})*x + ({c1})", "shade": "above0", "mark_roots": true, "xmin": -8, "xmax": 8, "ymin": -4, "ymax": 14}, "caption": "Δ = 0: the parabola only touches the x-axis, at x = {r}."}$j$::jsonb) where id = 'M1.4.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - ({s})*x + ({m})", "mark_roots": true, "xmin": -8, "xmax": 8, "ymin": -12, "ymax": 14}, "caption": "Roots x₁, x₂ without solving"}$j$::jsonb) where id = 'M1.4.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "({a})*x^2 + ({B})*x + ({C})", "shade": "below0", "mark_roots": true, "xmin": -7, "xmax": 8, "ymin": -12, "ymax": 12}, "caption": "Opens upward: below 0 between the roots."}$j$::jsonb) where id = 'M1.4.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - ({k})*x", "shade": "below0", "mark_roots": true, "xmin": -7, "xmax": 8, "ymin": -12, "ymax": 12}, "caption": "x² − kx = x(x − k): roots 0 and {k}."}$j$::jsonb) where id = 'M1.4.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "(x - ({p}))*(x - ({q}))", "shade": "below0", "mark_roots": true, "xmin": -7, "xmax": 8, "ymin": -12, "ymax": 12}, "caption": "Below 0 exactly between the roots {p} and {q}."}$j$::jsonb) where id = 'M1.4.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 + ({B})*x + ({c0})", "shade": "none", "mark_roots": true, "xmin": -7, "xmax": 8, "ymin": -12, "ymax": 12}, "caption": "k = {B}: Δ = 0, the parabola just touches the x-axis."}$j$::jsonb) where id = 'M1.4.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "-(x - ({p}))*(x - ({q}))", "shade": "above0", "mark_roots": true, "xmin": -7, "xmax": 8, "ymin": -12, "ymax": 12}, "caption": "a < 0: above 0 only between {p} and {q}."}$j$::jsonb) where id = 'M1.4.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "({=2*c})*x^2 - ({=2*c})*x + ({c})", "shade": "above0", "mark_roots": true, "xmin": -7, "xmax": 8, "ymin": -12, "ymax": 12}, "caption": "Opens upward and never meets the x-axis: above 0 everywhere."}$j$::jsonb) where id = 'M1.4.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - 2*x - 3", "shade": "below0", "mark_roots": true}, "caption": "Below the axis between −1 and 3."}$j$::jsonb) where id = 'M1.4.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "number-line", "params": {"intervals": "(-inf,2)", "points": [-2, 2], "min": -5, "max": 5}, "caption": "x < 2 becomes −x > −2 after multiplying by −1."}$j$::jsonb) where id = 'M1.4.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 + 1", "shade": "above0"}, "caption": "The whole curve is above the x-axis."}$j$::jsonb) where id = 'M1.4.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "(x-2)^2", "mark_roots": true}, "caption": "The parabola only touches the axis at x = 2."}$j$::jsonb) where id = 'M1.4.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - 2*x + 3", "shade": "above0"}, "caption": "Δ = 4 − 12 < 0: the valley never reaches the axis."}$j$::jsonb) where id = 'M1.4.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "4 - x^2", "shade": "above0", "mark_roots": true}, "caption": "Above the axis between −2 and 2."}$j$::jsonb) where id = 'M1.4.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "x^2 - 4", "shade": "below0", "mark_roots": true}, "caption": "x² − 4 is negative only between −2 and 2."}$j$::jsonb) where id = 'M1.4.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "number-line", "params": {"intervals": "(-inf,1)U[4,inf)", "min": -3, "max": 8}, "caption": "Hollow dot = excluded ( ), filled dot = included [ ]."}$j$::jsonb) where id = 'M1.4.sp002';
update topic_notes set body = $j$## Quick summary
- Two units for angles: a full turn is 360° or 2π radians, so 180° = π rad. Multiply by π/180 to get radians, by 180/π to get degrees (1 rad ≈ 57.3°).
- Smaller than a degree: 1° = 60′ (minutes) and 1′ = 60″ (seconds). So 30′ = ½°.
- Arc length s = rθ and sector area S = ½r²θ — θ must be in RADIANS.
- Any angle: start on the positive x-axis and turn anticlockwise. For a point P(x, y) on the end side, r = √(x² + y²), sin α = y/r, cos α = x/r, tan α = y/x.
- Signs by quadrant: I all positive, II only sin, III only tan, IV only cos ("All Students Take Calculus").

::w[unit-circle] {"angle": 135, "units": "rad"} || α = 135° = 3π/4 lies in quadrant II: sin is positive, cos is negative.

## Key ideas
- On the unit circle (r = 1) the point at angle α is (cos α, sin α): cos is how far across, sin how far up.
- π/6 = 30°, π/4 = 45°, π/3 = 60°, π/2 = 90°, π = 180°, 3π/2 = 270°, 2π = 360°.
- Angles that differ by 2π (360°) end on the same side, so they have the same sin, cos and tan. A negative angle turns clockwise.
- tan α = y/x has no value where x = 0 (α = π/2, 3π/2).
- From the tutor's notes: an object turning at angular speed ω turns θ = ωt and moves s = rθ along the circle, so v = ωr.

## See it move
::w[unit-circle] {"angle": 210, "units": "rad"} || α = 210° = 7π/6 lies in quadrant III: sin and cos are both negative, tan is positive.


## Formulas
:::formula
$$\theta_{\text{rad}} = \theta^\circ \times \frac{\pi}{180},\quad 1^\circ = 60',\quad 1' = 60''$$
Degrees to radians: multiply by π/180. Radians to degrees: multiply by 180/π.
- $\theta_{\text{rad}}$: theta in radians (rad = radian)
- $\theta^\circ$: theta in degrees (°)
- $1'$: one minute (′) = 1/60 of a degree
- $1''$: one second (″) = 1/60 of a minute

**When:** Every question that mixes degrees and radians, and before using s = rθ or S = ½r²θ.
:::
:::formula
$$s = r\theta$$
Arc length: radius × angle in radians.
- $s$: arc length (the curved distance)
- $r$: radius
- $\theta$: theta: the angle at the centre, in RADIANS

**When:** Length of a curved edge, distance travelled round a circle.
:::
:::formula
$$S = \tfrac12 r^2\theta = \tfrac12 s r$$
Sector area: half of radius² × angle in radians.
- $S$: sector area (a slice like a pizza piece)
- $r$: radius
- $\theta$: theta: the angle in RADIANS
- $s$: its arc length

**When:** Area of a fan or pizza-slice shape.
:::
:::formula
$$r = \sqrt{x^2 + y^2},\quad \sin\alpha = \frac{y}{r},\quad \cos\alpha = \frac{x}{r},\quad \tan\alpha = \frac{y}{x}$$
Trig of ANY angle from a point P(x, y) on its end side.
- $x, y$: coordinates of the point P (they may be negative)
- $r$: radius: the distance OP, always positive
- $\alpha$: alpha: the angle from the positive x-axis to OP
- $\sin, \cos, \tan$: sine, cosine, tangent

**When:** "The terminal side of α passes through P(…)" questions.
:::
:::formula
$$\text{I: all}+,\quad \text{II: }\sin +,\quad \text{III: }\tan +,\quad \text{IV: }\cos +$$
Which ratios are positive in each quadrant (All Students Take Calculus).
- $I, II, III, IV$: quadrants 1, 2, 3, 4 (Roman numerals), anticlockwise from the top right
- $ASTC$: All Students Take Calculus: All, Sin, Tan, Cos are the positive ones in I, II, III, IV

**When:** Choosing the + or − sign after a square root, or the sign of a value.
:::
:::formula
$$\sin\tfrac{\pi}{6} = \tfrac12,\ \sin\tfrac{\pi}{4} = \tfrac{\sqrt2}{2},\ \sin\tfrac{\pi}{3} = \tfrac{\sqrt3}{2},\ \sin\tfrac{\pi}{2} = 1;\quad \tan\tfrac{\pi}{4} = 1,\ \tan\tfrac{\pi}{3} = \sqrt3$$
The special values written with radians (π/6 = 30°, π/4 = 45°, π/3 = 60°). cos runs the other way: cos π/3 = 1/2, cos π/6 = √3/2.
- $\tfrac{\pi}{6}, \tfrac{\pi}{4}, \tfrac{\pi}{3}$: 30°, 45°, 60°
- $\pi$: pi ≈ 3.14; as an angle π rad = 180°

**When:** Expressions like (sin π/4 + cos π/4)·tan π/4 — no calculator.
:::

## Worked example
:::example A circle has radius 2 m. How long is the arc for a centre angle of 30′ (30 minutes)?
---
1. Minutes to degrees: 30′ = 30/60 = ½°.
2. Degrees to radians: $\tfrac12 \times \frac{\pi}{180} = \frac{\pi}{360}$ rad.
3. $s = r\theta = 2 \times \frac{\pi}{360} = \frac{\pi}{180}$ m.

**Answer:** $\frac{\pi}{180}$ m
:::

## Common mistakes
:::mistake
- Using degrees in s = rθ or S = ½r²θ: change to radians first.
- Turning π/180 upside down: 135° = 135 × π/180 = 3π/4, not 4π/3.
- Taking r = x + y for a point: r = √(x² + y²) (P(−3, 4) has r = 5, not 1 or 7).
- Putting r into tan: tan α = y/x.
- Forgetting the sign: cos is negative in quadrants II and III.
:::

## No-calculator tricks
:::tip
- Cancel first: 135 × π/180 → 135/180 = 3/4 → 3π/4.
- Learn the radian list: 30° = π/6, 45° = π/4, 60° = π/3, 120° = 2π/3, 135° = 3π/4, 150° = 5π/6.
- Back to degrees: replace π by 180°: 5π/3 = 5 × 180°/3 = 300°.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_math', 2, 7);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{Dg}", "units": "rad"}, "caption": "{=Dg}° = {=(Dg)*pi/180|exact} rad."}$j$::jsonb) where id = 'M2.7.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 1, "units": "deg"}, "caption": "One degree is split into 60 minutes; one minute into 60 seconds."}$j$::jsonb) where id = 'M2.7.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{Dg}", "units": "rad"}, "caption": "The arc for {=(Dg)*pi/180|exact} rad is {=(Dg)*pi/180|exact} of the radius long (on a unit circle)."}$j$::jsonb) where id = 'M2.7.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{Dg}", "units": "rad"}, "caption": "A slice of {=(Dg)*pi/180|exact} rad is {=(Dg)*pi/180|exact} ÷ 2π of the whole disc."}$j$::jsonb) where id = 'M2.7.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{=(atan(y/x) + 180*(x < 0) + 360*(x > 0)*(y < 0))}"}, "caption": "P({x}, {y}) is at distance r = √({x}² + {y}²) = {r} from O; the angle starts on the positive x-axis."}$j$::jsonb) where id = 'M2.7.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{=(atan(y/x) + 180*(x < 0) + 360*(x > 0)*(y < 0))}"}, "caption": "P({x}, {y}) is at distance r = √({x}² + {y}²) = {r} from O; the angle starts on the positive x-axis."}$j$::jsonb) where id = 'M2.7.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{A}", "units": "rad"}, "caption": "At {=(A)*pi/180|exact} the point on the unit circle is (cos, sin) = ({=cos(A)|exact}, {=sin(A)|exact})."}$j$::jsonb) where id = 'M2.7.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{X}", "units": "rad"}, "caption": "At {=(X)*pi/180|exact} the point on the unit circle is ({=cos(X)|exact}, {=sin(X)|exact})."}$j$::jsonb) where id = 'M2.7.t101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{=atan(k) + 180*(x < 0) + 360*(x > 0)*(k < 0)}"}, "caption": "P({x}, {y}): tan α = y ÷ x = {k|exact}."}$j$::jsonb) where id = 'M2.7.t102';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{=(atan(y/x) + 180*(x < 0) + 360*(x > 0)*(y < 0))}"}, "caption": "P({x}, {y}) is at distance r = √({x}² + {y}²) = {r} from O; the angle starts on the positive x-axis."}$j$::jsonb) where id = 'M2.7.t103';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 150, "units": "rad"}, "caption": "Quadrant II: up (sin +), left (cos −)."}$j$::jsonb) where id = 'M2.7.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 57.3, "units": "rad"}, "caption": "One radian: the arc is as long as the radius."}$j$::jsonb) where id = 'M2.7.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 200, "units": "rad"}, "caption": "200° is in quadrant III."}$j$::jsonb) where id = 'M2.7.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 30, "units": "rad"}, "caption": "30° and 30° + 360° = 390° end on the same side."}$j$::jsonb) where id = 'M2.7.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 135, "units": "rad"}, "caption": "135° = 3π/4 in quadrant II."}$j$::jsonb) where id = 'M2.7.sp001';
update topic_notes set body = $j$## Quick summary
- Everything starts from sin²α + cos²α = 1 and tan α = sin α ÷ cos α: one value plus the quadrant gives all the others.
- Reduction ("odd changes, even keeps; sign by quadrant"): π ± α and 2π − α keep the name (sin stays sin); π/2 ± α swaps sin ↔ cos. The sign is the sign of the ORIGINAL function where the angle lands, pretending α is small.
- Sum and difference: sin(α ± β) = sin α cos β ± cos α sin β; cos(α ± β) = cos α cos β ∓ sin α sin β; tan(α ± β) = (tan α ± tan β) ÷ (1 ∓ tan α tan β).
- Double angle (put β = α): sin 2α = 2 sin α cos α; cos 2α = cos²α − sin²α = 1 − 2sin²α = 2cos²α − 1.
- Half angle (cos 2x read backwards): sin²(α/2) = (1 − cos α)/2, cos²(α/2) = (1 + cos α)/2 — the sign comes from the quadrant of α/2.

::w[unit-circle] {"angle": 30, "units": "rad", "show_reflect": "pi-minus"} || π − α mirrors the point across the y-axis: same sin, opposite cos.

## Key ideas
- Divide top and bottom by cos α to turn sin and cos into tan: (cos α − sin α)/(cos α + sin α) = (1 − tan α)/(1 + tan α).
- 1 + tan²α = sec²α (divide sin²α + cos²α = 1 by cos²α); the tutor wrote it as sec²θ − tan²θ = 1.
- Any angle in 3 steps (card F10): find the quadrant; write the angle as 180° − θ (II), 180° + θ (III) or 360° − θ (IV) with θ acute; the answer is the value of θ with the quadrant's sign (All Students Take Calculus). sin 150° = sin(180° − 30°) = +sin 30° = 1/2.
- With 90° ± θ or 270° ± θ the name SWAPS (sin ↔ cos): sin 150° = sin(90° + 60°) = +cos 60° = 1/2 — the same answer. 180° and 360° keep the name, so they are the easier way.
- Exact values from sums: 15° = 45° − 30°, 75° = 45° + 30°, 105° = 60° + 45°.
- Sanity check: sin and cos are never bigger than 1. An answer like sin 2θ = 3/2 means a slip somewhere.
- CSCA favourites (Dec 2025 had 7 trig-identity questions out of 48): cos 2α from sin α, sin(α/2) from cos α with a quadrant, cos(π/12), which reduction formula is wrong, tan α from a ratio of sin and cos.

## See it move
::w[unit-circle] {"angle": 30, "units": "rad", "show_reflect": "pi-plus"} || π + α turns the point half round: sin and cos both change sign, tan stays the same.


## Formulas
:::formula
$$\sin^2\alpha + \cos^2\alpha = 1,\quad 1 + \tan^2\alpha = \sec^2\alpha$$
The Pythagorean identity: from one of sin, cos (or tan, sec) you get the other.
- $\alpha$: alpha: any angle
- $\sin^2\alpha$: (sin α)², the square of the sine
- $\sec\alpha$: secant α = 1/cos α

**When:** Given sin α, find cos α (or the other way round); given tan α, find sec α.
:::
:::formula
$$\tan\alpha = \frac{\sin\alpha}{\cos\alpha}$$
tan is sine divided by cosine (so its sign is + when sin and cos have the same sign).
- $\tan\alpha$: tangent of alpha
- $\sin\alpha, \cos\alpha$: sine and cosine of the same angle

**When:** tan from sin and cos; ratios like (sin α + cos α)/(sin α − cos α) — divide top and bottom by cos α.
:::
:::formula
$$\sin(\pi - \alpha) = \sin\alpha,\quad \cos(\pi - \alpha) = -\cos\alpha,\quad \sin(\pi + \alpha) = -\sin\alpha,\quad \tan(\pi + \alpha) = \tan\alpha,\quad \cos(-\alpha) = \cos\alpha,\quad \sin\left(\tfrac{\pi}{2} - \alpha\right) = \cos\alpha$$
Reduction formulas: an angle in any quadrant becomes an acute one, with a sign.
- $\pi \pm \alpha,\ 2\pi - \alpha$: keep the name (sin stays sin)
- $\tfrac{\pi}{2} \pm \alpha$: swap the name (sin ↔ cos)
- $\pi$: pi: half a turn (180°)

**When:** sin 150°, cos 240°, tan 300°…, and "which formula is wrong" questions.
:::
:::formula
$$\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta$$
Sine of a sum or difference: "sin cos ± cos sin" — the sign stays the same.
- $\alpha, \beta$: alpha and beta: any two angles

**When:** sin 75° = sin(45° + 30°), sin(α + β) from the four values.
:::
:::formula
$$\cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$$
Cosine of a sum or difference: "cos cos ∓ sin sin" — the sign FLIPS.
- $\alpha, \beta$: alpha and beta: any two angles

**When:** cos 15° = cos(45° − 30°), cos(π/12) = cos(π/4 − π/6).
:::
:::formula
$$\tan(\alpha \pm \beta) = \frac{\tan\alpha \pm \tan\beta}{1 \mp \tan\alpha\tan\beta}$$
Tangent of a sum or difference (with β = α: tan 2α = 2 tan α ÷ (1 − tan²α)).
- $\tan\alpha, \tan\beta$: tangent of alpha and of beta

**When:** Given tan α and tan β; tan 15° = tan(45° − 30°); tan 2α from tan α.
:::
:::formula
$$\sin 2\alpha = 2\sin\alpha\cos\alpha$$
Double angle for sine.
- $2\alpha$: twice the angle alpha

**When:** sin 2α from sin α (draw the triangle for cos α first).
:::
:::formula
$$\cos 2\alpha = \cos^2\alpha - \sin^2\alpha = 1 - 2\sin^2\alpha = 2\cos^2\alpha - 1$$
Double angle for cosine — three forms: pick the one that uses what you are given.
- $\cos^2\alpha$: (cos α)², the square of the cosine

**When:** Given sin α only → 1 − 2sin²α. Given cos α only → 2cos²α − 1.
:::
:::formula
$$\sin^2\frac{\alpha}{2} = \frac{1 - \cos\alpha}{2},\quad \cos^2\frac{\alpha}{2} = \frac{1 + \cos\alpha}{2}$$
Half angle: from cos α to the sine or cosine of half the angle (take a square root; choose the sign from where α/2 is).
- $\frac{\alpha}{2}$: half of the angle alpha

**When:** cos α given (often with its quadrant), sin(α/2) or cos(α/2) asked — the most tested CSCA trig idea (9 recalled questions).
:::
:::formula
$$\text{II: } 180^\circ - \theta,\quad \text{III: } 180^\circ + \theta,\quad \text{IV: } 360^\circ - \theta\quad (\theta \text{ acute})$$
Any angle in three steps: (1) find its quadrant; (2) write it as 180° − θ, 180° + θ or 360° − θ with θ between 0° and 90° (the reference angle); (3) the answer is the value of θ with the sign of that quadrant (All Students Take Calculus). With 180° and 360° the name never changes.
- $\theta$: theta: the reference angle — the acute angle between the line and the x-axis (0°–90°)
- $I, II, III, IV$: quadrants: 0°–90°, 90°–180°, 180°–270°, 270°–360°
- $ASTC$: All Students Take Calculus: All, Sin, Tan, Cos are the positive ones in I, II, III, IV

**When:** sin 150°, cos 240°, tan 300° … any angle from 90° to 360°: no long formula list needed.
:::

## Worked example
:::example $\tan\theta = \frac{3}{4}$ and θ is acute. Find $\sin 2\theta$ and $\cos 2\theta$.
---
1. Triangle: opposite 3, adjacent 4, hypotenuse 5, so $\sin\theta = \frac35$ and $\cos\theta = \frac45$.
2. $\sin 2\theta = 2\sin\theta\cos\theta = 2 \times \frac35 \times \frac45 = \frac{24}{25}$.
3. $\cos 2\theta = \cos^2\theta - \sin^2\theta = \frac{16}{25} - \frac{9}{25} = \frac{7}{25}$.
4. Check: $\left(\frac{24}{25}\right)^2 + \left(\frac{7}{25}\right)^2 = \frac{576 + 49}{625} = 1$ ✓

**Answer:** $\sin 2\theta = \frac{24}{25},\ \cos 2\theta = \frac{7}{25}$
:::

## Common mistakes
:::mistake
- Using sec θ = 5/4 in place of cos θ = 4/5: 2 × 3/5 × 5/4 = 3/2 is impossible (sin is never above 1).
- cos 2α = sin²α − cos²α is backwards: it is cos²α − sin²α.
- Forgetting to square: sin α = 1/4 gives cos 2α = 1 − 2 × (1/16) = 7/8, not 1 − 2 × (1/4).
- Taking the half-angle sign from α instead of α/2.
- sin(α + β) = sin α + sin β — wrong; use the sum formula.
- tan(π + α) = −tan α — wrong: tan repeats every π, so tan(π + α) = tan α.
:::

## No-calculator tricks
:::tip
- Signs in the sum formulas: sin keeps the sign (± → ±), cos flips it (± → ∓).
- sin α = 3/5 (acute): sin 2α = 24/25, cos 2α = 7/25. sin α = 5/13: sin 2α = 120/169, cos 2α = 119/169.
- cos 15° = sin 75° = (√6 + √2)/4 ≈ 0.97; sin 15° = cos 75° = (√6 − √2)/4 ≈ 0.26.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_math', 2, 8);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(b/a)}", "hyp": "{c}", "show": "ratios"}, "caption": "Opposite {b}, adjacent {a}, hypotenuse {c}: sin α = {b}/{c}, cos α = {a}/{c}."}$j$::jsonb) where id = 'M2.8.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(b/a)}", "hyp": "{c}", "show": "ratios"}, "caption": "Opposite {b}, adjacent {a}, hypotenuse {c}: sin α = {b}/{c}, cos α = {a}/{c}."}$j$::jsonb) where id = 'M2.8.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{=atan(y/x) + 180*(x < 0) + 360*(x > 0)*(y < 0)}"}, "caption": "The point ({=x/r|exact}, {=y/r|exact}) on the unit circle: tan = up ÷ across."}$j$::jsonb) where id = 'M2.8.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(abs(t))}", "hyp": 5, "show": "ratios"}, "caption": "tan α = {t|exact}: opposite ÷ adjacent."}$j$::jsonb) where id = 'M2.8.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{Dg}", "units": "deg"}, "caption": "{Dg}° is {ref}° away from the x-axis, in quadrant {quad}."}$j$::jsonb) where id = 'M2.8.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 50, "units": "rad", "show_reflect": "none"}, "caption": "Two angles α and β stacked: sin(α + β) is the height of the second turn."}$j$::jsonb) where id = 'M2.8.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 50, "units": "rad", "show_reflect": "none"}, "caption": "cos(α − β) is the dot product of the two unit vectors at α and β."}$j$::jsonb) where id = 'M2.8.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(1/p)}", "hyp": 4, "show": "ratios"}, "caption": "tan α = 1/{p}: opposite 1, adjacent {p}."}$j$::jsonb) where id = 'M2.8.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(b/a)}", "hyp": "{c}", "show": "ratios"}, "caption": "Opposite {b}, adjacent {a}, hypotenuse {c}: sin α = {b}/{c}, cos α = {a}/{c}."}$j$::jsonb) where id = 'M2.8.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 60, "units": "rad", "show_reflect": "none"}, "caption": "cos 2α: double the angle on the unit circle."}$j$::jsonb) where id = 'M2.8.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 60, "units": "rad", "show_reflect": "none"}, "caption": "α and half of it on the unit circle."}$j$::jsonb) where id = 'M2.8.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 60, "units": "rad", "show_reflect": "none"}, "caption": "Doubling the angle: from α to 2α on the unit circle."}$j$::jsonb) where id = 'M2.8.t101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 120, "units": "rad", "show_reflect": "none"}, "caption": "α and α/2: halving the angle can move it to another quadrant."}$j$::jsonb) where id = 'M2.8.t102';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 15, "units": "rad", "show_reflect": "none"}, "caption": "π/12 = π/4 − π/6: the difference of two special angles."}$j$::jsonb) where id = 'M2.8.t103';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(t)}", "hyp": 5, "show": "ratios"}, "caption": "tan α = {t|exact}: opposite ÷ adjacent."}$j$::jsonb) where id = 'M2.8.t104';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=atan(b/a)}", "hyp": "{c}", "show": "ratios"}, "caption": "Opposite {b}, adjacent {a}, hypotenuse {c}."}$j$::jsonb) where id = 'M2.8.t105';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 30, "units": "rad", "show_reflect": "pi-plus"}, "caption": "π + α: half a turn changes the sign of sin and cos but not of tan."}$j$::jsonb) where id = 'M2.8.sp101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 30, "units": "rad", "show_reflect": "none"}, "caption": "Doubling the angle."}$j$::jsonb) where id = 'M2.8.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": 45, "hyp": 4, "show": "pythagoras"}, "caption": "Divide Pythagoras by the adjacent side squared."}$j$::jsonb) where id = 'M2.8.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 30, "units": "rad", "show_reflect": "none"}, "caption": "π/2 + α: a quarter turn further."}$j$::jsonb) where id = 'M2.8.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 50, "units": "rad", "show_reflect": "none"}, "caption": "Adding two angles."}$j$::jsonb) where id = 'M2.8.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": "{Dg}", "units": "deg"}, "caption": "{=Dg}° is {=ref}° away from the x-axis, in quadrant {=quad}."}$j$::jsonb) where id = 'M2.8.t012';
update topic_notes set body = $j$## Quick summary
- y = sin x and y = cos x are waves between −1 and 1 that repeat every 2π. y = tan x repeats every π and has no top or bottom (vertical asymptotes at x = π/2 + kπ).
- y = A sin(ωx + φ) + k: the amplitude |A| stretches the wave up and down, ω squeezes it sideways, φ slides it, k lifts it.
- Period T = 2π/|ω| for sin and cos, T = π/|ω| for tan. Maximum k + |A|, minimum k − |A|.
- Parity: sin x and tan x are odd (f(−x) = −f(x), symmetric about the origin); cos x is even (f(−x) = f(x), symmetric about the y-axis).
- Shift: y = sin(ωx + φ) = sin ω(x + φ/ω) is y = sin ωx moved LEFT by φ/ω (not by φ).

::w[trig-graph] {"A": 2, "w": 1, "phi": 0, "k": 0, "fn": "sin"} || y = 2 sin x: twice as tall, same period 2π.

## Key ideas
- sin x increases on [−π/2, π/2]; cos x decreases on [0, π]; tan x increases on each (−π/2 + kπ, π/2 + kπ) but NOT on its whole domain.
- sin x = 0 at x = kπ; cos x = 0 at x = π/2 + kπ; maxima of sin at π/2 + 2kπ, of cos at 2kπ.
- Range: sin and cos give [−1, 1] (ends included); tan gives every real number.
- Dec 2025 Q31 asked for the true statement about y = cos x: period 2π (not odd, not cos(x + π) = cos x, not increasing on [0, π]).

## See it move
::w[trig-graph] {"A": 1, "w": 2, "phi": 0, "k": 0, "fn": "sin"} || y = sin 2x: squeezed — period 2π/2 = π.


## Formulas
:::formula
$$y = A\sin(\omega x + \varphi) + k:\quad T = \frac{2\pi}{|\omega|};\qquad y = \tan(\omega x + \varphi):\quad T = \frac{\pi}{|\omega|}$$
The (minimum positive) period: how far along x before the graph repeats.
- $T$: period: the length of one full wave
- $A$: amplitude (height of the wave)
- $\omega$: omega: the number in front of x
- $\varphi$: phi: the phase (slides the graph, does not change T)

**When:** "The minimum positive period of y = sin(2x + π/3) is…" → 2π/2 = π.
:::
:::formula
$$y_{\max} = k + |A|,\qquad y_{\min} = k - |A|$$
The highest and lowest values of y = A sin(ωx + φ) + k (sin and cos swing between −1 and 1).
- $y_{\max}, y_{\min}$: the maximum and minimum value of y
- $|A|$: amplitude (half the height of the wave, always positive)
- $k$: the middle line the wave swings around

**When:** Maximum, minimum or range of A sin(…) + k or A cos(…) + k.
:::
:::formula
$$\sin(-x) = -\sin x,\quad \cos(-x) = \cos x,\quad \tan(-x) = -\tan x$$
Parity: sin and tan are odd functions, cos is even.
- $odd$: f(−x) = −f(x): symmetric about the origin
- $even$: f(−x) = f(x): symmetric about the y-axis

**When:** "Which statement about y = cos x is true?", "f(x) = a sin x + …, f(−2) = ?".
:::
:::formula
$$y = \sin(\omega x + \varphi) = \sin\omega\left(x + \frac{\varphi}{\omega}\right)$$
The graph of y = sin(ωx + φ) is the graph of y = sin ωx moved left by φ/ω (right if φ < 0).
- $\frac{\varphi}{\omega}$: phi ÷ omega: the real sideways shift
- $\omega, \varphi$: omega (in front of x) and phi (added inside)

**When:** Shifting graphs: "move y = sin 2x left by π/6 → y = sin(2x + π/3)".
:::

## Worked example
:::example Find the minimum positive period, the maximum and the minimum of $y = 3\sin\left(2x + \frac{\pi}{3}\right) - 1$.
---
1. Period: $T = \frac{2\pi}{|\omega|} = \frac{2\pi}{2} = \pi$ (the $+\frac{\pi}{3}$ only slides it).
2. $\sin(\ldots)$ is between −1 and 1, so $3\sin(\ldots)$ is between −3 and 3.
3. Subtract 1: maximum $3 - 1 = 2$, minimum $-3 - 1 = -4$.

**Answer:** $T = \pi$, max 2, min −4
:::

## Common mistakes
:::mistake
- Period 2πω instead of 2π/ω.
- tan has period π, not 2π.
- Shift by φ instead of φ/ω: y = sin(2x + π/3) is y = sin 2x moved left by π/6.
- Maximum = A + k even when A is negative: use |A|.
- Saying tan x is increasing on its whole domain — only on each interval between asymptotes.
:::

## No-calculator tricks
:::tip
- Periods: sin/cos 2π/ω, tan π/ω. ω = 2 → π; ω = 1/2 → 4π.
- cos is the even one ("cos is c-ymmetric about the y-axis"); sin and tan are odd.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_math', 2, 9);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": "{A}", "w": "{w}", "phi": 0, "k": 0, "fn": "sin"}, "caption": "y = {A} sin({w|exact}x): one full wave every {T|exact}."}$j$::jsonb) where id = 'M2.9.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": "{A}", "w": 1, "phi": 0, "k": "{k}", "fn": "sin"}, "caption": "y = {A} sin x {signed(k)} swings between {mn} and {mx}."}$j$::jsonb) where id = 'M2.9.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": 1, "w": 1, "phi": 0, "k": 0, "fn": "sin"}, "caption": "y = sin x is symmetric about the origin; y = cos x about the y-axis."}$j$::jsonb) where id = 'M2.9.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": 1, "w": "{w}", "phi": "{=ph*180/pi}", "k": 0, "fn": "sin"}, "caption": "y = sin({w}x + {ph|exact}) is y = sin {w}x moved left by {sh|exact}."}$j$::jsonb) where id = 'M2.9.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": "{A}", "w": "{w}", "phi": "{=ph*180/pi}", "k": 0, "fn": "sin"}, "caption": "One full wave every {T|exact}."}$j$::jsonb) where id = 'M2.9.t101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": "{A}", "w": "{w}", "phi": "{=ph*180/pi}", "k": "{k}", "fn": "sin"}, "caption": "The wave swings {=abs(A)} above and below the middle line y = {k}."}$j$::jsonb) where id = 'M2.9.t102';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": 1, "w": 1, "phi": 0, "k": 0, "fn": "cos"}, "caption": "y = cos x: even, period 2π, falling on [0, π]."}$j$::jsonb) where id = 'M2.9.sp101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": 1, "w": 1, "phi": 0, "k": 0, "fn": "sin"}, "caption": "y = sin x for comparison; tan = sin ÷ cos shoots up where cos = 0."}$j$::jsonb) where id = 'M2.9.sp102';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": 1, "w": 1, "phi": 0, "k": 0, "fn": "cos"}, "caption": "y = cos x is symmetric about the y-axis."}$j$::jsonb) where id = 'M2.9.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "trig-graph", "params": {"A": 1, "w": 1, "phi": 0, "k": 0, "fn": "sin"}, "caption": "sin and cos repeat every 2π; tan every π."}$j$::jsonb) where id = 'M2.9.q002';
update topic_notes set body = $j$## Quick summary
- Scalars have only a size (distance, speed, time, mass). Vectors have a size AND a direction (displacement, velocity, acceleration, force).
- Distance is the length of the path you actually travelled. Displacement is the straight-line arrow from start to finish.
- Average speed = total distance ÷ total time. Average velocity = total displacement ÷ total time.
- Acceleration is how fast the VELOCITY changes: a = (v − u)/t. Changing direction at constant speed is also acceleration.

::w[vector-2d] {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"} || 3 m east then 4 m north: distance travelled 7 m, displacement (the orange arrow) only 5 m.

## Key ideas
- Go out and come back: distance > 0 but displacement = 0, so average velocity = 0.
- Two perpendicular legs (east then north): displacement = √(a² + b²) — think 3-4-5 triangles.
- Distance ≥ |displacement|, with equality only for straight-line motion without turning back.
- km/h ÷ 3.6 = m/s (36 km/h = 10 m/s, 72 km/h = 20 m/s, 108 km/h = 30 m/s).

## See it move
::w[motion-graph] {"mode": "x-t", "u": 5, "a": -2, "t_end": 5} || Out and back: the position rises then falls back — distance keeps growing while the displacement returns towards zero.


## Formulas
:::formula
$$\bar{v}_{speed} = \frac{\text{total distance}}{\text{total time}}$$
Average speed: how much path per second, direction ignored.
- $\bar{v}_{speed}$: average speed (m/s or km/h)

**When:** 'Average speed' questions, or any path that turns.
:::
:::formula
$$\bar{v} = \frac{\Delta x}{\Delta t}$$
Average velocity: displacement per second, with a direction.
- $\Delta x$: displacement (start → finish)
- $\Delta t$: time taken

**When:** 'Average velocity' questions.
:::
:::formula
$$s = \sqrt{a^2 + b^2}$$
Size of the displacement after two perpendicular legs a and b (Pythagoras).
- $a, b$: the two perpendicular legs
- $s$: straight-line displacement

**When:** East-then-north type paths.
:::
:::formula
$$1\ \text{m/s} = 3.6\ \text{km/h}$$
Unit conversion: km/h ÷ 3.6 → m/s; m/s × 3.6 → km/h.
- $\text{km/h}$: kilometres per hour

**When:** Mixed units in a question.
:::
:::formula
$$a = \frac{v - u}{t}$$
Acceleration = change in velocity per second.
- $a$: acceleration (m/s²)
- $u, v$: velocity at the start / end

**When:** Rate of change of velocity.
:::

## Worked example
:::example A car drives 3 km east and then 4 km north in 0.5 h. Find its average speed and the size of its average velocity.
---
1. Distance = 3 + 4 = 7 km → average speed = 7 / 0.5 = 14 km/h.
2. Displacement = √(3² + 4²) = 5 km (straight line from start to end).
3. Average velocity = 5 / 0.5 = 10 km/h, pointing north-east (53° north of east).

**Answer:** 14 km/h; 10 km/h
:::

## Common mistakes
:::mistake
- Giving the average SPEED when the question asks for average VELOCITY.
- Adding perpendicular legs (3 + 4) instead of using Pythagoras (5).
- Averaging two speeds for equal DISTANCES as (v₁ + v₂)/2 — it is 2v₁v₂/(v₁ + v₂).
- Converting km/h → m/s by multiplying by 3.6 instead of dividing.
:::

## No-calculator tricks
:::tip
- 3-4-5, 6-8-10, 5-12-13 triangles appear again and again.
- ÷3.6 = ×10 then ÷36: 72 km/h → 720/36 = 20 m/s.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 1);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "Not to scale: {a} m east + {b} m north. Path length {d} m; straight-line displacement {c} m."}$j$::jsonb) where id = 'P1.1.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 3, "v": 4, "show": "vectors"}, "caption": "Half a lap: path πr = {halfspeed|pi}×{t} m along the track, but the displacement is the straight diameter 2r = {=2*r} m."}$j$::jsonb) where id = 'P1.1.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": "{vm}", "a": 0, "t_end": 5}, "caption": "{vm} m/s: the position grows by {vm} m every second ({vk} km/h)."}$j$::jsonb) where id = 'P1.1.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 4, "a": 0, "t_end": 5}, "caption": "The slower half takes more time, which pulls the overall average below {arith} km/h."}$j$::jsonb) where id = 'P1.1.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "{a} km east + {b} km north → displacement {c} km."}$j$::jsonb) where id = 'P1.1.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": "{vs}", "a": 0, "t_end": "{T}"}, "caption": "The same trip at the average speed: a straight x–t line"}$j$::jsonb) where id = 'P1.1.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": "{v}", "a": 0, "t_end": "{t}"}, "caption": "Position rises by Δx in Δt: the slope is the velocity"}$j$::jsonb) where id = 'P1.1.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{t}"}, "caption": "The slope of the v–t line is the acceleration"}$j$::jsonb) where id = 'P1.1.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 4, "ay": 0, "bx": "{=-4*d2/d1}", "by": 0, "op": "add"}, "caption": "Out and back: the resultant displacement is the difference"}$j$::jsonb) where id = 'P1.1.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": "{v}", "a": 0, "t_end": 10}, "caption": "Steady speed: a straight x–t line"}$j$::jsonb) where id = 'P1.1.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 4, "a": 0, "t_end": 5}, "caption": "Front enters … back leaves: tunnel + train length"}$j$::jsonb) where id = 'P1.1.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 4, "a": 0, "t_end": 5}, "caption": "A flat part of the x–t graph is the stop: time passes, no distance"}$j$::jsonb) where id = 'P1.1.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{t}"}, "caption": "Slope = acceleration, with v in m/s"}$j$::jsonb) where id = 'P1.1.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-(u+w)/t}", "t_end": "{t}"}, "caption": "The line crosses zero: the velocity reverses"}$j$::jsonb) where id = 'P1.1.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 4, "a": 0, "t_end": 5}, "caption": "The slow half eats the time budget"}$j$::jsonb) where id = 'P1.1.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 2, "bx": 0, "by": 0, "op": "components"}, "caption": "A vector: an arrow with length and direction."}$j$::jsonb) where id = 'P1.1.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4}, "caption": "Constant speed, but the velocity arrow keeps turning."}$j$::jsonb) where id = 'P1.1.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 3, "v": 5}, "caption": "Back to the start: displacement zero."}$j$::jsonb) where id = 'P1.1.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 2, "a": 2, "t_end": 5}, "caption": "The speedometer would follow this line moment by moment."}$j$::jsonb) where id = 'P1.1.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 3, "v": 5}, "caption": "a (magenta) points into the bend even at constant speed."}$j$::jsonb) where id = 'P1.1.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 4, "a": 0, "t_end": 5}, "caption": "One direction only: distance = displacement."}$j$::jsonb) where id = 'P1.1.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "3 + 4 at right angles = 5, not 7."}$j$::jsonb) where id = 'P1.1.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "30 m east + 40 m north (scaled ÷10)."}$j$::jsonb) where id = 'P1.1.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": "{v}", "a": 0, "t_end": "{t}"}, "caption": "On average {v} km every hour: {d} km in {t} h."}$j$::jsonb) where id = 'P1.1.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{R}", "v": "{=pi*R/t}", "show": "vectors"}, "caption": "Path: two half circles (2πR). Displacement: the straight line AC = 4R = {=4*R} m."}$j$::jsonb) where id = 'P1.1.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": "{a}", "ay": 0, "bx": 0, "by": "{b}", "op": "add"}, "caption": "{a} km east + {b} km north: the displacement is the hypotenuse, {c} km."}$j$::jsonb) where id = 'P1.1.t018';
update topic_notes set body = $j$## Quick summary
- A force does WORK when it moves something along the direction of the force: W = Fs cos θ (unit: joule, J = N·m).
- θ is the angle between the force and the movement. Pull along the motion → W = Fs; at 90° → no work; opposite (like friction) → negative work.
- Power is how FAST work is done: P = W/t (unit: watt, W = J/s).
- For something moving at speed v under a force F along the motion: P = Fv. At top (constant) speed the engine's force just equals the resistance.

::w[force-diagram] {"scene": "box-pull", "show": "components", "m": 5, "mu": 0.2, "F": 40, "angle": 37} || A pull at an angle: only F cos θ (along the floor) does work on the moving box.

## Key ideas
- Carrying a bag along a level path: your upward force does NO work (90° to the motion).
- Friction always does negative work on a sliding object: W = −μmg·s.
- Lifting at constant speed: work = mgh, power = mgh/t.
- Rated (maximum) power P: maximum speed v_max = P/f, where f is the total resistance.
- Work is a SCALAR (unit J), even though force and displacement are vectors: vector · vector → scalar.
- Three cases: θ = 0° → positive work W = Fs; θ = 90° → zero work; θ = 180° → negative work W = −Fs.
- Efficiency η = P_out ÷ P_in × 100 %: the useful part of the input. The input is always bigger; the rest is wasted (heat, sound).

## See it move
::w[energy-ramp] {"h": 5, "m": 2, "mu": 0.2, "angle": 30, "track": "ramp"} || With friction, part of the energy becomes heat: that is the (negative) work done by friction.


## Formulas
:::formula
$$W = Fs\cos\theta$$
Work = force × distance moved × cosine of the angle between them.
- $W$: work (J)
- $F$: force (N)
- $s$: distance moved (m)
- $\theta$: angle between F and the motion

**When:** Work done by ONE particular force.
:::
:::formula
$$W_f = -\mu mg\, s$$
Work done by sliding friction on a horizontal surface (negative: it takes energy away).
- $\mu$: coefficient of friction
- $s$: distance slid (m)

**When:** Energy lost to friction.
:::
:::formula
$$P = \frac{W}{t}$$
Power = work done per second.
- $P$: power (W)
- $t$: time (s)

**When:** Lifting, motors, “how much work per second”. Time in minutes? Change to seconds first (20 min = 1200 s).
:::
:::formula
$$P = \frac{Fs}{t} = Fv$$
Power of a force F that moves something at speed v along the force: work Fs done in time t, so P = Fs/t = Fv.
- $s$: distance moved (m)
- $t$: time (s)
- $v$: speed (m/s), v = s/t

**When:** Cars, trains, rated power. At top speed the driving force F equals the resistance f, so this becomes P = f·v (card F5).
:::
:::formula
$$P = f\,v_{max} \;\Rightarrow\; v_{max} = \frac{P}{f}$$
At top speed the driving force F equals the resistance f, so P = Fv (card F4) becomes P = f·v. Rearranged: v_max = P ÷ f and f = P ÷ v_max.
- $P$: power of the engine (W)
- $f$: total resistive force (N)
- $v_{max}$: top speed (m/s)

**When:** 'Maximum speed of a car / locomotive', or power / resistance at a steady top speed.
:::
:::formula
$$W = Fs$$
Positive work: the force points the same way as the motion (θ = 0°, cos 0° = 1), so all of the force does work.
- $W$: work (J)
- $F$: force along the motion (N)
- $s$: distance moved (m)

**When:** A push or pull along the motion; lifting at a steady speed (W = Fh = mgh).
:::
:::formula
$$W = 0$$
Zero work: a force at right angles to the motion (θ = 90°, cos 90° = 0) does no work. No movement (s = 0) means no work either.
- $W$: work (J)
- $\theta$: 90°: force at right angles to the motion

**When:** Carrying a bag along a level path, gravity or the normal force on a level floor, the pull towards the centre of a circle, holding something still.
:::
:::formula
$$W = -Fs$$
Negative work: the force points opposite to the motion (θ = 180°, cos 180° = −1); it takes energy away.
- $W$: work (J)
- $F$: force against the motion (N)
- $s$: distance moved (m)

**When:** Friction, brakes, air resistance; gravity on something moving up.
:::
:::formula
$$P = \frac{mgh}{t}$$
Power to lift a mass m through a height h in a time t at a steady speed: the work done is mgh, shared over t seconds.
- $P$: power (W)
- $m$: mass lifted (kg)
- $h$: height (m)
- $t$: time (s)

**When:** Motors, cranes, pumps, lifts, a person running up stairs. Time in minutes? Change to seconds first (20 min = 1200 s).
:::
:::formula
$$\eta = \frac{P_{out}}{P_{in}} \times 100\%$$
Efficiency = useful output ÷ input, as a percentage (powers, or energies over the same time). It is always below 100 %: the rest is wasted as heat and sound.
- $\eta$: efficiency (%)
- $P_{out}$: useful output power (W)
- $P_{in}$: input power (W)

**When:** Motors, pumps, cranes. For lifting, P_out = mgh/t (F9); at a steady speed, P_out = Fv (F4). kW → W first.
:::

## Worked example
:::example A 10 N force acts at 60° above the horizontal and moves a block 4 m along the floor. How much work does the force do?
---
1. The angle between the force and the motion is 60°.
2. W = Fs cos θ = 10 × 4 × cos 60°.
3. W = 40 × ½ = 20 J.

**Answer:** 20 J
:::

## Common mistakes
:::mistake
- Forgetting cos θ (40 J instead of 20 J).
- Using sin θ instead of cos θ.
- Counting friction when the question asks only for the work done by the pull.
- Forgetting kW → W (× 1000) in power questions.
- Efficiency upside down (P_in ÷ P_out) gives more than 100 % — impossible.
:::

## No-calculator tricks
:::tip
- cos 60° = ½, cos 30° = √3/2, cos 0° = 1, cos 90° = 0.
- P = Fv: 2000 N × 30 m/s = 60 000 W = 60 kW.
- 60 % of 20 kW = 0.6 × 20 000 = 12 000 W.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 10);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": "{th}"}, "caption": "The along-the-floor part F cos {th}° does the work."}$j$::jsonb) where id = 'P1.10.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mu}", "F": "{F}", "angle": 0}, "caption": "Pull {F} N forward, friction {f} N backward."}$j$::jsonb) where id = 'P1.10.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{=min(h,50)}", "m": "{=min(m,20)}", "track": "drop"}, "caption": "Raising {m} kg by {h} m stores {W} J of potential energy."}$j$::jsonb) where id = 'P1.10.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 10, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Balanced forces at top speed: driving force = resistance."}$j$::jsonb) where id = 'P1.10.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 10, "mu": 0.1, "F": 40, "angle": 0}, "caption": "Driving force P/v = {F} N against resistance {f} N."}$j$::jsonb) where id = 'P1.10.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mu}", "F": "{=f+5}", "angle": 0}, "caption": "Friction acts against the sliding"}$j$::jsonb) where id = 'P1.10.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 10, "m": "{=min(20, W/100)}", "track": "drop"}, "caption": "Energy transferred each second"}$j$::jsonb) where id = 'P1.10.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 5, "mu": 0.2, "F": 12, "angle": 0}, "caption": "Driving force × speed = power"}$j$::jsonb) where id = 'P1.10.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 5, "mu": 0.2, "F": 10, "angle": 0}, "caption": "At top speed the forces balance"}$j$::jsonb) where id = 'P1.10.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": 0}, "caption": "Vertical forces, horizontal motion"}$j$::jsonb) where id = 'P1.10.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 5, "mu": 0.2, "F": 12, "angle": 0}, "caption": "Power = force × speed"}$j$::jsonb) where id = 'P1.10.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": 0}, "caption": "Force along the motion: θ = 0°, W = Fs"}$j$::jsonb) where id = 'P1.10.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": 0, "F": "{F}", "angle": 0}, "caption": "Weight and the normal force are at 90° to the motion: they do no work"}$j$::jsonb) where id = 'P1.10.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Friction points against the motion: θ = 180°"}$j$::jsonb) where id = 'P1.10.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": 0, "F": "{F}", "angle": 0}, "caption": "Only the push is along the motion"}$j$::jsonb) where id = 'P1.10.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": "{th}"}, "caption": "Only F cos θ does work"}$j$::jsonb) where id = 'P1.10.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "book-on-table", "show": "forces", "m": "{m}"}, "caption": "A force, but no movement"}$j$::jsonb) where id = 'P1.10.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": "{m}", "show": "forces"}, "caption": "The pull is always at 90° to the motion"}$j$::jsonb) where id = 'P1.10.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": "{m}", "mu": 0, "F": "{F}", "angle": "{th}"}, "caption": "Only F cos θ works"}$j$::jsonb) where id = 'P1.10.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": "{m}", "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work mgh done in t seconds"}$j$::jsonb) where id = 'P1.10.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": 10, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work mgh, time in SECONDS"}$j$::jsonb) where id = 'P1.10.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": 5, "angle": "{th}", "mu": 0}, "caption": "Along the slope: mg sin θ"}$j$::jsonb) where id = 'P1.10.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mu}", "F": "{F}", "angle": 0}, "caption": "Pull forward, friction back"}$j$::jsonb) where id = 'P1.10.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{f}", "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": 2, "t_end": 4, "highlight": "none"}, "caption": "Speeding up from rest"}$j$::jsonb) where id = 'P1.10.t030';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": "{th}"}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t031';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t032';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F1}", "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t033';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": 5, "angle": "{th}", "mu": 0}, "caption": "Along the slope: mg sin θ"}$j$::jsonb) where id = 'P1.10.t034';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": "{m}", "angle": "{th}", "mu": "{mu}"}, "caption": "Friction = μ mg cos θ"}$j$::jsonb) where id = 'P1.10.t035';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t036';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": "{th}"}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t037';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": 5, "angle": "{th}", "mu": 0}, "caption": "Along the slope: mg sin θ"}$j$::jsonb) where id = 'P1.10.t038';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{f}", "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t039';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t040';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t041';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": 45, "g": 10}, "caption": "v = gt grows, so mg·v grows"}$j$::jsonb) where id = 'P1.10.t042';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": "{a}", "ay": 0, "bx": 0, "by": "{b}", "op": "add"}, "caption": "East leg works, north leg does not"}$j$::jsonb) where id = 'P1.10.t043';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t044';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "Up −mgh, down +mgh"}$j$::jsonb) where id = 'P1.10.t045';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 4, "ay": 0, "bx": 0, "by": 3, "op": "add"}, "caption": "Back to the start"}$j$::jsonb) where id = 'P1.10.t046';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "Gravity ⟂ velocity"}$j$::jsonb) where id = 'P1.10.t047';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t048';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t049';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t050';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": "{L}"}, "caption": "Tension ⟂ motion"}$j$::jsonb) where id = 'P1.10.t074';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": 5, "angle": 30, "mu": 0}, "caption": "Along the slope: mg sin θ"}$j$::jsonb) where id = 'P1.10.t077';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t051';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t052';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "Only the drop counts"}$j$::jsonb) where id = 'P1.10.t053';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": 5, "angle": "{th}", "mu": 0}, "caption": "Along the slope: mg sin θ"}$j$::jsonb) where id = 'P1.10.t076';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t075';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": "{th}"}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t054';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t055';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Friction = μmg"}$j$::jsonb) where id = 'P1.10.t056';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": 5, "angle": "{th}", "mu": 0}, "caption": "Along the slope: mg sin θ"}$j$::jsonb) where id = 'P1.10.t057';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 60}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t058';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t059';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t060';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t061';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t062';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t063';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t064';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t065';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t066';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Friction always against the motion"}$j$::jsonb) where id = 'P1.10.t067';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 10, "h0": 30, "g": 10}, "caption": "Only the net drop counts"}$j$::jsonb) where id = 'P1.10.t068';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 15, "h0": 0, "g": 10}, "caption": "Drag always against the motion"}$j$::jsonb) where id = 'P1.10.t069';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": 2, "t_end": 5, "highlight": "area"}, "caption": "Average speed = v/2"}$j$::jsonb) where id = 'P1.10.t070';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 50, "angle": 53}, "caption": "Only the part along the motion works"}$j$::jsonb) where id = 'P1.10.t071';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity: mgh"}$j$::jsonb) where id = 'P1.10.t072';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": 5, "angle": "{th}", "mu": 0}, "caption": "Along the slope: mg sin θ"}$j$::jsonb) where id = 'P1.10.t073';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": "{mu}", "F": "{F}", "angle": 37}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t078';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": "{mu}", "F": "{F}", "angle": 37}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t079';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 37, "mu": "{mu}"}, "caption": "mg sin θ along, mg cos θ into the slope"}$j$::jsonb) where id = 'P1.10.t080';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t081';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 30, "mu": 0}, "caption": "mg sin θ along, mg cos θ into the slope"}$j$::jsonb) where id = 'P1.10.t082';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t083';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t084';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t085';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t086';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t087';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0.3, "F": 0, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t088';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t089';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 30, "mu": 0}, "caption": "mg sin θ along, mg cos θ into the slope"}$j$::jsonb) where id = 'P1.10.t090';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": "{L}"}, "caption": "Drop = L − L cos θ"}$j$::jsonb) where id = 'P1.10.t091';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 37, "mu": "{mu}"}, "caption": "mg sin θ along, mg cos θ into the slope"}$j$::jsonb) where id = 'P1.10.t092';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": 37}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t093';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t094';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t095';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t096';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t097';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": 37}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t098';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": "{th}", "mu": "{mu}"}, "caption": "mg sin θ along, mg cos θ into the slope"}$j$::jsonb) where id = 'P1.10.t099';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 37, "mu": 0}, "caption": "mg sin θ along, mg cos θ into the slope"}$j$::jsonb) where id = 'P1.10.t100';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t102';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t103';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t104';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": 37}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t105';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": "{th}", "mu": 0}, "caption": "mg sin θ along, mg cos θ into the slope"}$j$::jsonb) where id = 'P1.10.t106';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 30, "mu": 0}, "caption": "mg sin θ along, mg cos θ into the slope"}$j$::jsonb) where id = 'P1.10.t107';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": 45, "g": 10}, "caption": "Average speed = gt/2"}$j$::jsonb) where id = 'P1.10.t108';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 3, "m": 1, "show": "vectors"}, "caption": "Push along the arc"}$j$::jsonb) where id = 'P1.10.t109';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0.5, "F": 0, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t110';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work against gravity"}$j$::jsonb) where id = 'P1.10.t111';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 37, "h0": 0}, "caption": "Still moving sideways at the top"}$j$::jsonb) where id = 'P1.10.t112';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t113';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t114';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Split the force into parts"}$j$::jsonb) where id = 'P1.10.t115';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "hanging", "show": "forces", "m": 10, "a": 0}, "caption": "Only part of the input lifts the load; the rest becomes heat and sound."}$j$::jsonb) where id = 'P1.10.t116';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "hanging", "show": "forces", "m": "{m}", "a": 0}, "caption": "Useful output: mgh every {t} s."}$j$::jsonb) where id = 'P1.10.t117';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "hanging", "show": "forces", "m": "{m}", "a": 0}, "caption": "Useful energy mgh, delivered by the useful power η × P_in."}$j$::jsonb) where id = 'P1.10.t118';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "hanging", "show": "forces", "m": "{m}", "a": 0}, "caption": "Steady speed: pull = weight, P_out = mgv."}$j$::jsonb) where id = 'P1.10.t119';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "hanging", "m": 5}, "caption": "Vertical force, horizontal motion → no work."}$j$::jsonb) where id = 'P1.10.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "m": 2, "mu": 0, "F": 10, "angle": 0}, "caption": "1 N pushing through 1 m = 1 J."}$j$::jsonb) where id = 'P1.10.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.3, "angle": 30, "track": "ramp"}, "caption": "The red heat bar is the energy removed by friction."}$j$::jsonb) where id = 'P1.10.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 10, "m": 2, "track": "drop"}, "caption": "Same energy gained; only the rate differs."}$j$::jsonb) where id = 'P1.10.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 5, "mu": 0.4, "F": 20, "angle": 0}, "caption": "Balanced: constant speed."}$j$::jsonb) where id = 'P1.10.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 20, "angle": 60}, "caption": "At 60° only half the force (F cos 60°) pulls along."}$j$::jsonb) where id = 'P1.10.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": 10, "angle": 60}, "caption": "Only F cos θ does work."}$j$::jsonb) where id = 'P1.10.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 10, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Top speed: driving force = resistance."}$j$::jsonb) where id = 'P1.10.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{=f/(10*m)}", "F": "{F}", "angle": 0}, "caption": "Pull {F} N forwards, friction {f} N backwards, over {s} m."}$j$::jsonb) where id = 'P1.10.t120';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": "{m}", "mu": "{=f/(10*m)}", "F": "{F}", "angle": 0}, "caption": "Net force {=F-f} N over {s} m."}$j$::jsonb) where id = 'P1.10.t121';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": 5, "mu": 0, "F": "{F}", "angle": 60}, "caption": "Only F cos 60° = {=F/2} N pulls along the floor."}$j$::jsonb) where id = 'P1.10.t122';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{vmax}", "a": 0, "t_end": 5}, "caption": "At the top speed {vmax} m/s the driving force just equals the resistance."}$j$::jsonb) where id = 'P1.10.t123';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{v}", "a": 0, "t_end": 5}, "caption": "Steady top speed {v} m/s: driving force = resistance = {f} N."}$j$::jsonb) where id = 'P1.10.t124';
update topic_notes set body = $j$## Quick summary
- Kinetic energy is energy of motion: KE = ½mv². It depends on the SQUARE of the speed and is never negative.
- Gravitational potential energy is energy of height: PE = mgh, measured from a chosen zero level.
- A stretched or squashed spring stores elastic energy ½kx².
- Work–energy theorem: the NET work done on an object equals its change in kinetic energy: W_net = ½mv² − ½mu².

::w[energy-ramp] {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "ramp"} || Sliding down: the blue PE bar shrinks exactly as the yellow KE bar grows.

## Key ideas
- Double the speed → 4 × the kinetic energy.
- ΔKE = ½m(v² − u²), NOT ½m(v − u)².
- KE and momentum are different: KE = ½mv² (scalar, J), p = mv (vector, kg·m/s); KE = p²/(2m).
- Only height CHANGES matter for PE: ΔPE = mgΔh.
- Work ⇒ energy: the work done on an object is the energy it gains (E = W). Lifting at a steady speed: W = Fh = mgh.
- Two kinds of potential energy: gravitational (height, mgh) and elastic (a spring, ½kx²).

## See it move
::w[energy-ramp] {"h": 5, "m": 2, "mu": 0.3, "angle": 30, "track": "ramp"} || With friction some energy becomes heat (red): less KE at the bottom.


## Formulas
:::formula
$$E_k = \frac{1}{2}mv^2$$
Kinetic energy of a mass m moving at speed v.
- $E_k$: kinetic energy (J)
- $m$: mass (kg)
- $v$: speed (m/s)

**When:** Energy of anything moving.
:::
:::formula
$$E_p = mgh$$
Gravitational potential energy at height h above the zero level.
- $E_p$: potential energy (J)
- $h$: height (m)

**When:** Lifting, falling, slopes.
:::
:::formula
$$E_{el} = \frac{1}{2}kx^2$$
Elastic potential energy stored in a spring stretched or compressed by x (also written E_p = ½kx²). k is the spring constant: a stiffer spring has a bigger k.
- $k$: spring constant (N/m)
- $x$: extension or compression (m)

**When:** Springs, catapults, bouncing. A spring launching a mass on a smooth floor: ½kx² = ½mv² → x = √(mv²/k).
:::
:::formula
$$W_{net} = \frac{1}{2}mv^2 - \frac{1}{2}mu^2$$
Work–energy theorem: the net work done on an object equals its change in kinetic energy, W = ΔE = E₂ − E₁ = ½mv₂² − ½mv₁² = ½m(v₂² − v₁²). Here u = v₁ (before) and v = v₂ (after). From rest (u = 0): W = ½mv².
- $W_{net}$: work done by the net force (J)
- $u, v$: speed before / after (m/s)

**When:** Forces acting over a distance with a change of speed.
:::
:::formula
$$E_k = \frac{p^2}{2m}$$
Kinetic energy from momentum.
- $p$: momentum (kg·m/s)

**When:** Comparing objects with the same momentum.
:::
:::formula
$$E = W$$
Work ⇒ energy: the work done on an object is the energy it gains (both in joules). Energy is the ability to do work.
- $E$: energy gained (J)
- $W$: work done (J)

**When:** Lifting at a steady speed: W = Fh = mgh becomes PE. Pushing from rest on a smooth floor: W = Fs becomes KE.
:::

## Worked example
:::example A 2 kg object speeds up from 3 m/s to 5 m/s. How much net work is done on it?
---
1. KE before = ½ × 2 × 3² = 9 J.
2. KE after = ½ × 2 × 5² = 25 J.
3. W_net = 25 − 9 = 16 J.

**Answer:** 16 J
:::

## Common mistakes
:::mistake
- Using ½m(v − u)² (gives 4 J above) instead of ½m(v² − u²).
- Forgetting the ½ in ½mv².
- Confusing kinetic energy with momentum.
- Forgetting cm → m in ½kx².
:::

## No-calculator tricks
:::tip
- ½mv²: halve the mass first (½ × 4 × 3² = 2 × 9 = 18).
- v² − u² = (v − u)(v + u): 5² − 3² = 2 × 8 = 16.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 11);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{=max(0.5, v^2/20)}", "m": "{=min(m, 20)}", "track": "drop"}, "caption": "Falling from {=v^2/20} m gives {v} m/s: all the PE becomes KE = {K} J."}$j$::jsonb) where id = 'P1.11.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{=min(h, 50)}", "m": "{=min(m, 20)}", "track": "drop"}, "caption": "At the top: PE = mgh = {E} J."}$j$::jsonb) where id = 'P1.11.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": "{m}", "track": "ramp"}, "caption": "Energy bars: the KE gained equals the net work done ({W} J)."}$j$::jsonb) where id = 'P1.11.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{xm}", "k": "{k}", "m": "{m}"}, "caption": "At full compression all the energy is elastic (PE bar); at x = 0 it is all kinetic."}$j$::jsonb) where id = 'P1.11.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.3, "angle": 30, "track": "ramp"}, "caption": "Each board removes the same energy (like friction here): KE falls in equal steps."}$j$::jsonb) where id = 'P1.11.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{x}", "k": "{k}", "m": 1}, "caption": "Stretch x stores ½kx²"}$j$::jsonb) where id = 'P1.11.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{=max(0.5, v^2/20)}", "m": "{=min(m, 20)}", "track": "drop"}, "caption": "Work raises the kinetic energy"}$j$::jsonb) where id = 'P1.11.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{=p/m}", "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Same object, momentum and energy"}$j$::jsonb) where id = 'P1.11.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v}", "angle": "{th}", "h0": "{h}"}, "caption": "Energy has no direction"}$j$::jsonb) where id = 'P1.11.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{=max(0.5, v^2/20)}", "m": 10, "track": "drop"}, "caption": "Twice the speed, four times the energy"}$j$::jsonb) where id = 'P1.11.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": "{m}", "mu": 0, "angle": 30, "track": "drop"}, "caption": "Work done lifting = PE gained"}$j$::jsonb) where id = 'P1.11.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0, "F": "{F}", "angle": 0}, "caption": "Work done → kinetic energy"}$j$::jsonb) where id = 'P1.11.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": "{m}", "mu": 0, "F": "{F}", "angle": 0}, "caption": "Fs = ½mv²"}$j$::jsonb) where id = 'P1.11.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Momentum p = mv, kinetic energy p²/2m"}$j$::jsonb) where id = 'P1.11.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "E_k = p²/2m"}$j$::jsonb) where id = 'P1.11.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 1, "m": "{m}", "mu": 0, "angle": 30, "track": "ramp"}, "caption": "½kx² → ½mv²"}$j$::jsonb) where id = 'P1.11.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Moving bodies"}$j$::jsonb) where id = 'P1.11.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Moving bodies"}$j$::jsonb) where id = 'P1.11.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Moving bodies"}$j$::jsonb) where id = 'P1.11.t030';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t031';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Moving bodies"}$j$::jsonb) where id = 'P1.11.t032';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "KE → PE on the way up"}$j$::jsonb) where id = 'P1.11.t033';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t034';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t035';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Moving bodies"}$j$::jsonb) where id = 'P1.11.t036';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t037';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t038';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Moving bodies"}$j$::jsonb) where id = 'P1.11.t039';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t040';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t041';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "KE → PE going up"}$j$::jsonb) where id = 'P1.11.t042';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "Same speed, new direction"}$j$::jsonb) where id = 'P1.11.t043';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t044';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t045';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t046';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t047';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t048';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t049';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t077';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t050';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t051';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t052';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t053';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t054';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "KE and momentum"}$j$::jsonb) where id = 'P1.11.t055';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t056';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t057';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "KE and momentum"}$j$::jsonb) where id = 'P1.11.t058';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t059';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t060';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t061';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t062';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "KE and momentum"}$j$::jsonb) where id = 'P1.11.t063';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t064';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t065';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "KE and momentum"}$j$::jsonb) where id = 'P1.11.t066';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE ↔ KE"}$j$::jsonb) where id = 'P1.11.t067';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "KE → PE going up"}$j$::jsonb) where id = 'P1.11.t068';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t069';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t070';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t071';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": 5, "angle": 30, "mu": 0}, "caption": "Height = L sin θ"}$j$::jsonb) where id = 'P1.11.t072';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t073';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "KE and momentum"}$j$::jsonb) where id = 'P1.11.t074';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t075';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → change in KE"}$j$::jsonb) where id = 'P1.11.t076';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t078';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t079';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": "{th}", "mu": 0}, "caption": "mg sin θ and friction μmg cos θ"}$j$::jsonb) where id = 'P1.11.t080';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t081';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t082';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 37, "mu": 0.25}, "caption": "mg sin θ and friction μmg cos θ"}$j$::jsonb) where id = 'P1.11.t083';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 30, "mu": 0}, "caption": "mg sin θ and friction μmg cos θ"}$j$::jsonb) where id = 'P1.11.t084';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t085';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t086';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Energy changes form"}$j$::jsonb) where id = 'P1.11.t087';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "Fastest at the bottom"}$j$::jsonb) where id = 'P1.11.t088';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t089';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t090';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t091';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t092';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t093';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 4, "m2": 3, "v2": 0, "type": "explosion"}, "caption": "Equal and opposite momentum"}$j$::jsonb) where id = 'P1.11.t094';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "Start high enough for the loop"}$j$::jsonb) where id = 'P1.11.t095';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "PE → KE → friction"}$j$::jsonb) where id = 'P1.11.t096';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Energy changes form"}$j$::jsonb) where id = 'P1.11.t097';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Energy changes form"}$j$::jsonb) where id = 'P1.11.t098';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "PE → KE → friction"}$j$::jsonb) where id = 'P1.11.t099';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "v = √(gR)"}$j$::jsonb) where id = 'P1.11.t100';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t102';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": 2, "t_end": 5, "highlight": "slope"}, "caption": "Slope = acceleration"}$j$::jsonb) where id = 'P1.11.t103';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t104';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 37, "h0": 20}, "caption": "Angle does not change the energy"}$j$::jsonb) where id = 'P1.11.t105';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Energy changes form"}$j$::jsonb) where id = 'P1.11.t106';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Energy changes form"}$j$::jsonb) where id = 'P1.11.t107';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t108';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t109';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.2, "F": 20, "angle": 0}, "caption": "Net work → ΔKE"}$j$::jsonb) where id = 'P1.11.t110';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 4, "m2": 3, "v2": 0, "type": "explosion"}, "caption": "Equal and opposite momentum"}$j$::jsonb) where id = 'P1.11.t111';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "KE → PE"}$j$::jsonb) where id = 'P1.11.t112';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": 5, "angle": 37, "mu": 0.25}, "caption": "mg sin θ and friction μmg cos θ"}$j$::jsonb) where id = 'P1.11.t113';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Elastic energy ½kx²"}$j$::jsonb) where id = 'P1.11.t114';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Energy changes form"}$j$::jsonb) where id = 'P1.11.t115';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 20, "m": 1, "track": "drop"}, "caption": "From 4× the height you land at 2× the speed — 4× the energy."}$j$::jsonb) where id = 'P1.11.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "track": "ramp"}, "caption": "Gravity's work shows up as the KE gained."}$j$::jsonb) where id = 'P1.11.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 10, "m": 2, "track": "drop"}, "caption": "Lifting stores mgh as PE."}$j$::jsonb) where id = 'P1.11.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 1, "m": 2, "track": "drop"}, "caption": "Only the change mgΔh matters."}$j$::jsonb) where id = 'P1.11.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 4, "v1": 2, "m2": 1, "v2": -4, "type": "elastic"}, "caption": "4 kg at 2 m/s and 1 kg at 4 m/s both have 8 J."}$j$::jsonb) where id = 'P1.11.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "track": "bowl"}, "caption": "KE rises and falls but never goes below zero."}$j$::jsonb) where id = 'P1.11.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "track": "ramp"}, "caption": "PE ↔ KE."}$j$::jsonb) where id = 'P1.11.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 4, "mu": 0.3, "angle": 30, "track": "ramp"}, "caption": "Friction turns KE into heat."}$j$::jsonb) where id = 'P1.11.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": 1, "t_end": "{=v-u}"}, "caption": "KE grows from ½ × {m} × {u}² to ½ × {m} × {v}²."}$j$::jsonb) where id = 'P1.11.t116';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": 0, "F": "{F}", "angle": 0}, "caption": "All the work {F} × {s} J goes into kinetic energy."}$j$::jsonb) where id = 'P1.11.t117';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{=sqrt(20*h)}", "h0": 0, "g": 10}, "caption": "Up {h} m and back down: same height at the end, same PE."}$j$::jsonb) where id = 'P1.11.t118';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{v0}", "a": "{=-3*k}", "t_end": 2}, "caption": "Each board takes the same kinetic energy: {v0} → {v1} → {v2} m/s."}$j$::jsonb) where id = 'P1.11.t119';
update topic_notes set body = $j$## Quick summary
- Mechanical energy = KE + PE. If only gravity (and springs) do work, it stays CONSTANT: KE + PE at the start = KE + PE at the end.
- Falling or sliding down a SMOOTH slope or curve of height h from rest: mgh = ½mv² → v = √(2gh). The shape of the path and the mass don't matter.
- Starting with speed u: ½mu² + mgh = ½mv² → v² = u² + 2gh.
- With friction, mechanical energy is NOT conserved: some becomes heat. Then ½mv² = mgh − (work done against friction).

::w[energy-ramp] {"h": 5, "m": 1, "mu": 0, "track": "bowl"} || Smooth bowl: KE and PE swap back and forth, the total stays the same.

## Key ideas
- Smooth = no friction → use conservation. Rough → subtract the friction work.
- Handy heights: 0.45 m → 3 m/s, 0.8 m → 4 m/s, 1.25 m → 5 m/s, 1.8 m → 6 m/s, 5 m → 10 m/s, 20 m → 20 m/s.
- A pendulum released from angle θ falls h = L(1 − cos θ).
- Thrown straight up: KE = PE at HALF the maximum height.
- Dropped from h: at height x = h/(n + 1) the KE is n times the PE (n = 1 → halfway).

## See it move
::w[shm] {"system": "pendulum", "A": 0.3, "L": 1} || Pendulum: fastest (most KE) at the bottom, momentarily still (all PE) at the ends.


## Formulas
:::formula
$$E_k + E_p = \text{constant}$$
Mechanical energy is conserved when only gravity (or springs) do work.
- $E_k$: kinetic energy (J)
- $E_p$: potential energy (J)

**When:** Smooth slopes, free fall, pendulums, throws.
:::
:::formula
$$v = \sqrt{2gh}$$
Speed after dropping a height h from rest (any smooth path).
- $h$: vertical drop (m)
- $v$: speed (m/s)

**When:** 'Slides from rest down a smooth curve of height h'.
:::
:::formula
$$v^2 = u^2 + 2gh$$
Speed after dropping h when it already had speed u.
- $u$: starting speed (m/s)

**When:** Moving at the top, or thrown from a height.
:::
:::formula
$$h = L(1 - \cos\theta)$$
Height a pendulum bob drops from angle θ to the lowest point.
- $L$: string length (m)
- $\theta$: release angle from the vertical

**When:** Pendulum speed at the bottom.
:::
:::formula
$$\tfrac{1}{2}mv^2 = mgh - W_f$$
With friction: the energy lost to friction W_f is subtracted.
- $W_f$: work done against friction (J)

**When:** Rough slopes, 'energy lost to friction'.
:::
:::formula
$$x = \frac{h}{n+1}$$
A body dropped from height h: at height x above the ground its kinetic energy is n times its potential energy.
- $x$: height where E_k = n × E_p (m)
- $h$: height it was dropped from (m)
- $n$: how many times E_k is bigger than E_p

**When:** “At what height is the KE n times the PE?” n = 1 (KE = PE) gives x = h/2. If the PE is 4 times the KE, turn it round: KE = ¼ PE, so put n = ¼: x = h/(¼ + 1) = 4h/5.
:::

## Worked example
:::example A block slides from rest down a smooth curve from a height of 1.8 m (g = 10 m/s²). Find its speed at the bottom.
---
1. Smooth → mechanical energy conserved: mgh = ½mv².
2. v² = 2gh = 2 × 10 × 1.8 = 36.
3. v = 6 m/s (the mass and the shape of the curve don't matter).

**Answer:** 6 m/s
:::

## Common mistakes
:::mistake
- Dropping the 2 (v = √(gh)) or the square root (v² = 2gh).
- Using v = √(2gh) when friction is present.
- Using the length of the slope instead of its vertical height.
- Forgetting the starting speed when the object is already moving.
:::

## No-calculator tricks
:::tip
- 2gh = 20h: h = 1.25 → 25 → v = 5.
- Half the max height ⇔ KE = PE ⇔ speed = u/√2.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 12);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": "{m}", "mu": 0, "track": "ramp"}, "caption": "PE mgh at the top → KE ½mv² at the bottom: v = {v} m/s."}$j$::jsonb) where id = 'P1.12.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{=max(0.5, h)}", "m": 1, "mu": 0, "track": "ramp"}, "caption": "Starting KE plus the PE lost gives the KE at the bottom."}$j$::jsonb) where id = 'P1.12.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": "{L}"}, "caption": "Released from {th}°: it drops {hd} m and reaches {v} m/s at the bottom."}$j$::jsonb) where id = 'P1.12.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": "{m}", "mu": 0.3, "angle": 30, "track": "ramp"}, "caption": "The red bar is energy turned into heat by friction."}$j$::jsonb) where id = 'P1.12.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "At {h} m (half of {H} m) the energy is half KE, half PE."}$j$::jsonb) where id = 'P1.12.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{H}", "m": "{m}", "track": "drop"}, "caption": "Potential energy turns into kinetic"}$j$::jsonb) where id = 'P1.12.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "Falling h metres adds 2gh to v²"}$j$::jsonb) where id = 'P1.12.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": "{L}"}, "caption": "The bob rises as it swings out"}$j$::jsonb) where id = 'P1.12.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": "{=min(m, 20)}", "mu": 0.3, "angle": 30, "track": "ramp"}, "caption": "Friction turns some energy into heat"}$j$::jsonb) where id = 'P1.12.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": "{m}", "mu": 0, "track": "bowl"}, "caption": "Smooth track: speed depends only on the drop"}$j$::jsonb) where id = 'P1.12.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": "{h}", "g": 10}, "caption": "Up, then down past the balcony"}$j$::jsonb) where id = 'P1.12.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Falling: PE turns into KE, the total stays mgh"}$j$::jsonb) where id = 'P1.12.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Falling: PE turns into KE, the total stays mgh"}$j$::jsonb) where id = 'P1.12.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Falling: PE turns into KE, the total stays mgh"}$j$::jsonb) where id = 'P1.12.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "Falling: PE turns into KE, the total stays mgh"}$j$::jsonb) where id = 'P1.12.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": 1, "mu": 0, "track": "bowl"}, "caption": "PE at the top ↔ KE at the bottom: mgh = ½mv²."}$j$::jsonb) where id = 'P1.12.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 6, "angle": 0, "h0": 5}, "caption": "Same energy, any direction"}$j$::jsonb) where id = 'P1.12.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 1, "v": 6, "m": 1, "show": "vectors"}, "caption": "Height difference 2R"}$j$::jsonb) where id = 'P1.12.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 37, "h0": 0}, "caption": "Sideways speed is kept"}$j$::jsonb) where id = 'P1.12.t030';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 45, "h0": 0}, "caption": "Any angle, same speed at a height"}$j$::jsonb) where id = 'P1.12.t031';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t032';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t033';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t034';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t035';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Spring energy counts too"}$j$::jsonb) where id = 'P1.12.t036';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Spring energy counts too"}$j$::jsonb) where id = 'P1.12.t037';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t038';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 1, "v": 6, "m": 1, "show": "vectors"}, "caption": "Drop of 2R"}$j$::jsonb) where id = 'P1.12.t039';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t040';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t041';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t042';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t043';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t044';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t045';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t046';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "Same height, same speed"}$j$::jsonb) where id = 'P1.12.t072';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t073';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t074';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t075';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t047';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t048';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t049';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "Friction takes some energy"}$j$::jsonb) where id = 'P1.12.t050';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t051';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "Friction takes some energy"}$j$::jsonb) where id = 'P1.12.t052';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "Same height, same speed"}$j$::jsonb) where id = 'P1.12.t053';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t054';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t055';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t056';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t057';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t058';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t076';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t059';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t060';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t061';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t062';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t077';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "PE → KE"}$j$::jsonb) where id = 'P1.12.t063';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "Same height, same speed"}$j$::jsonb) where id = 'P1.12.t064';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "Friction takes some energy"}$j$::jsonb) where id = 'P1.12.t065';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "Friction takes some energy"}$j$::jsonb) where id = 'P1.12.t066';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t067';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t068';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t069';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t070';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t071';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 6, "angle": 0, "h0": 2}, "caption": "Energy first, then the flight"}$j$::jsonb) where id = 'P1.12.t078';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t079';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "pulley", "show": "forces", "m": 2, "m2": 3, "mu": 0}, "caption": "Both masses move together"}$j$::jsonb) where id = 'P1.12.t080';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "pulley", "show": "forces", "m": 2, "m2": 3, "mu": 0}, "caption": "Both masses move together"}$j$::jsonb) where id = 'P1.12.t081';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "pulley", "show": "forces", "m": 2, "m2": 3, "mu": 0}, "caption": "Both masses move together"}$j$::jsonb) where id = 'P1.12.t082';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 1, "v": 6, "m": 1, "show": "forces"}, "caption": "Energy + centripetal force"}$j$::jsonb) where id = 'P1.12.t083';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 1, "v": 6, "m": 1, "show": "forces"}, "caption": "Energy + centripetal force"}$j$::jsonb) where id = 'P1.12.t084';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t085';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t086';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t087';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Spring + gravity"}$j$::jsonb) where id = 'P1.12.t088';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "Friction takes some energy"}$j$::jsonb) where id = 'P1.12.t089';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t090';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 15, "angle": 60, "h0": 0}, "caption": "Energy ignores direction"}$j$::jsonb) where id = 'P1.12.t091';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": 16, "g": 10}, "caption": "Height ∝ energy"}$j$::jsonb) where id = 'P1.12.t092';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t093';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Spring + gravity"}$j$::jsonb) where id = 'P1.12.t094';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t095';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 1, "v": 6, "m": 1, "show": "forces"}, "caption": "Energy + centripetal force"}$j$::jsonb) where id = 'P1.12.t096';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t097';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Spring + gravity"}$j$::jsonb) where id = 'P1.12.t098';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t099';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Spring + gravity"}$j$::jsonb) where id = 'P1.12.t100';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "bowl"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t102';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "Friction takes some energy"}$j$::jsonb) where id = 'P1.12.t103';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.2, "angle": 30, "track": "ramp"}, "caption": "Friction takes some energy"}$j$::jsonb) where id = 'P1.12.t104';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 45, "h0": 0}, "caption": "Height from u sin θ"}$j$::jsonb) where id = 'P1.12.t105';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 12, "angle": 37, "h0": 3}, "caption": "Up the ramp, then off"}$j$::jsonb) where id = 'P1.12.t106';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "drop"}, "caption": "¾ PE → KE"}$j$::jsonb) where id = 'P1.12.t107';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t108';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Spring + gravity"}$j$::jsonb) where id = 'P1.12.t109';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 1, "v": 6, "m": 1, "show": "forces"}, "caption": "Energy + centripetal force"}$j$::jsonb) where id = 'P1.12.t110';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 53, "h0": 0}, "caption": "Moving sideways at the top"}$j$::jsonb) where id = 'P1.12.t111';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 10, "h0": 0, "g": 10}, "caption": "h ∝ 1/g"}$j$::jsonb) where id = 'P1.12.t112';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "angle": 30, "track": "ramp"}, "caption": "KE + PE stays the same"}$j$::jsonb) where id = 'P1.12.t113';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "h = L(1 − cos θ)"}$j$::jsonb) where id = 'P1.12.t114';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 6, "angle": 0, "h0": 2}, "caption": "Energy first, then the flight"}$j$::jsonb) where id = 'P1.12.t115';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "track": "bowl"}, "caption": "Smooth: the total bar stays the same."}$j$::jsonb) where id = 'P1.12.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0, "track": "ramp"}, "caption": "Ramp or drop: v = √(2gh) = 10 m/s from 5 m."}$j$::jsonb) where id = 'P1.12.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "KE bar is full at the bottom of the swing."}$j$::jsonb) where id = 'P1.12.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 1, "mu": 0.3, "angle": 30, "track": "ramp"}, "caption": "Red = heat: mechanical energy goes down, total stays the same."}$j$::jsonb) where id = 'P1.12.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 5, "mu": 0, "track": "ramp"}, "caption": "More mass → more energy, same speed."}$j$::jsonb) where id = 'P1.12.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "At the top (20 m) all the energy is PE."}$j$::jsonb) where id = 'P1.12.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": 5, "m": 2, "mu": 0, "track": "ramp"}, "caption": "100 J of PE → 100 J of KE."}$j$::jsonb) where id = 'P1.12.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "KE ↔ PE swap on the way up and down."}$j$::jsonb) where id = 'P1.12.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "Air resistance takes {Wf} J; the rest of mgh becomes kinetic energy."}$j$::jsonb) where id = 'P1.12.t116';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": 1, "mu": 0, "track": "ramp"}, "caption": "PE mgh at the top → KE ½mv² at the bottom: v = {v} m/s."}$j$::jsonb) where id = 'P1.12.t117';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "At {h} m the speed has dropped from {u} to {v} m/s."}$j$::jsonb) where id = 'P1.12.t118';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "Dropping {=hc/100} m gives {v} m/s at the bottom."}$j$::jsonb) where id = 'P1.12.t119';
update topic_notes set body = $j$## Quick summary
- Uniform circular motion = going round a circle at constant SPEED. The direction keeps changing, so the VELOCITY changes and the object is accelerating.
- That acceleration points to the centre (centripetal) and has size a = v²/r = ω²r.
- To make a mass m go round, something must pull it inward with F = mv²/r — tension, friction, gravity or a normal force. 'Centripetal force' is a job, not a new kind of force.
- Angular velocity ω (rad/s) says how fast the angle turns; one full turn is 2π rad, so ω = 2π/T and v = ωr.

::w[circular-motion] {"r": 2, "v": 4, "m": 1, "show": "vectors"} || v (cyan) is along the tangent, a (magenta) points to the centre. Drag v: a = v²/r grows with the SQUARE of the speed.

## Key ideas
- Velocity is along the tangent; acceleration and net force point to the centre (they are perpendicular).
- If the string breaks, the object flies off along the tangent in a straight line — NOT outward along the radius.
- Every point on a rotating wheel has the same ω, but points farther out have bigger v = ωr.
- The centripetal force does no work (it is ⊥ to the motion), so the speed and kinetic energy stay constant.

## See it move
::w[circular-motion] {"r": 4, "v": 6, "m": 2, "show": "forces"} || F = mv²/r points to the centre. Drag r: a bigger circle needs a smaller force at the same speed.


## Formulas
:::formula
$$\omega = \frac{\theta}{t} = \frac{2\pi}{T}$$
Angular velocity: angle turned per second; one lap = 2π rad in one period T.
- $\omega$: angular velocity (rad/s)
- $\theta$: angle turned (rad)
- $T$: period: time for one lap (s)

**When:** Turning rate, laps, periods.
:::
:::formula
$$v = \frac{2\pi r}{T} = \omega r$$
Speed along the circle = circumference ÷ period = ω × radius.
- $v$: speed (m/s)
- $r$: radius (m)

**When:** Linking the linear speed with ω or T.
:::
:::formula
$$f = \frac{1}{T}$$
Frequency = laps per second.
- $f$: frequency (Hz = 1/s)

**When:** Questions in 'revolutions per second'; then ω = 2πf.
:::
:::formula
$$a = \frac{v^2}{r} = \omega^2 r$$
Centripetal acceleration, always towards the centre.
- $a$: centripetal acceleration (m/s²)

**When:** Size of the acceleration in circular motion.
:::
:::formula
$$F = \frac{mv^2}{r} = m\omega^2 r$$
Net inward force needed to keep mass m on the circle (F = ma).
- $F$: centripetal force (N)
- $m$: mass (kg)

**When:** Tension, friction or gravity that keeps something going round.
:::

## Worked example
:::example A 2 kg ball on a string goes round a horizontal circle of radius 0.5 m, making 2 laps every second. Find ω, v and the tension (take π² ≈ 10 only if needed).
---
1. f = 2 laps/s, so T = 1/f = 0.5 s.
2. ω = 2π/T = 2π/0.5 = 4π rad/s.
3. v = ωr = 4π × 0.5 = 2π m/s.
4. T_string = mω²r = 2 × (4π)² × 0.5 = 16π² ≈ 160 N.

**Answer:** ω = 4π rad/s, v = 2π m/s, tension ≈ 160 N
:::

## Common mistakes
:::mistake
- Forgetting to square v (or ω) in a = v²/r.
- Multiplying by r in v²/r (a bigger circle needs LESS force at the same speed).
- Using πr or πr² instead of the circumference 2πr.
- Thinking the object flies outward when released — it goes along the tangent.
- Mixing up ω (rad/s) and f (laps/s): ω = 2πf.
:::

## No-calculator tricks
:::tip
- v²/r: square first, then divide (6²/4 = 36/4 = 9).
- Ratios: F ∝ v²/r — double v → 4× force; double r (same v) → ½ force.
- With ω: F = mω²r ∝ r — double r (same ω) → 2× force.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 13);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": "{m}", "show": "forces"}, "caption": "F = mv²/r = {F} N points to the centre while the {obj} moves along the tangent at {v} m/s."}$j$::jsonb) where id = 'P1.13.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{=2*pi*r/T}", "m": 1, "show": "vectors"}, "caption": "One lap of 2π × {r} m every {T} s."}$j$::jsonb) where id = 'P1.13.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": 1, "show": "vectors"}, "caption": "ω = {w} rad/s at r = {r} m: v = {v} m/s, a = {a} m/s²."}$j$::jsonb) where id = 'P1.13.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "forces"}, "caption": "Change v and r with the sliders and compare the inward force F = mv²/r."}$j$::jsonb) where id = 'P1.13.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": 1, "show": "forces"}, "caption": "The road's friction points to the centre and supplies mv²/r; at the limit μmg = mv²/r."}$j$::jsonb) where id = 'P1.13.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 3, "show": "vectors"}, "caption": "One turn takes T seconds"}$j$::jsonb) where id = 'P1.13.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 3, "show": "vectors"}, "caption": "Turns per second × 2π = ω"}$j$::jsonb) where id = 'P1.13.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": "{m}", "show": "forces"}, "caption": "Tension ⟂ velocity"}$j$::jsonb) where id = 'P1.13.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "Angle swept per second = ω"}$j$::jsonb) where id = 'P1.13.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": 1, "show": "vectors"}, "caption": "v = ωr"}$j$::jsonb) where id = 'P1.13.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": 1, "show": "vectors"}, "caption": "a = v²/r points to the centre"}$j$::jsonb) where id = 'P1.13.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "One turn = 2π rad"}$j$::jsonb) where id = 'P1.13.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "Count the turns: θ ÷ 2π"}$j$::jsonb) where id = 'P1.13.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": 4, "m": "{m}", "show": "forces"}, "caption": "One lap every T seconds"}$j$::jsonb) where id = 'P1.13.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": 4, "m": "{m}", "show": "forces"}, "caption": "F = mω²r"}$j$::jsonb) where id = 'P1.13.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": "{m}", "show": "forces"}, "caption": "The string can only pull so hard"}$j$::jsonb) where id = 'P1.13.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "Farther out, faster"}$j$::jsonb) where id = 'P1.13.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "Same rim speed, different ω"}$j$::jsonb) where id = 'P1.13.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "Turns per minute → seconds per turn"}$j$::jsonb) where id = 'P1.13.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "360° every 60 minutes"}$j$::jsonb) where id = 'P1.13.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 4, "v": "{v}", "m": 1, "show": "vectors"}, "caption": "a = vω"}$j$::jsonb) where id = 'P1.13.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 5, "v": "{v}", "m": 1, "show": "vectors"}, "caption": "One lap = 2πr"}$j$::jsonb) where id = 'P1.13.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 0.5, "v": "{v}", "m": 0.2, "show": "forces"}, "caption": "F = mv²/r in SI units"}$j$::jsonb) where id = 'P1.13.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 5, "v": "{v}", "m": 1, "show": "forces"}, "caption": "Friction supplies mv²/r"}$j$::jsonb) where id = 'P1.13.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": 1, "show": "vectors"}, "caption": "Back where it started"}$j$::jsonb) where id = 'P1.13.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{=r*4}", "v": "{v}", "m": 1, "show": "vectors"}, "caption": "Rolling: rim speed = road speed"}$j$::jsonb) where id = 'P1.13.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "forces"}, "caption": "F ∝ r/T²"}$j$::jsonb) where id = 'P1.13.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "Same ω, a ∝ r"}$j$::jsonb) where id = 'P1.13.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "T = 2π√(r/a)"}$j$::jsonb) where id = 'P1.13.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": "{m}", "show": "forces"}, "caption": "The string tension points to the centre"}$j$::jsonb) where id = 'P1.13.t030';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 5, "v": "{v}", "m": 1, "show": "vectors"}, "caption": "a = v²/r"}$j$::jsonb) where id = 'P1.13.t031';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 4, "ay": 0, "bx": 0, "by": 4, "op": "sub"}, "caption": "Δv = v_after − v_before"}$j$::jsonb) where id = 'P1.13.t032';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "180° = π rad"}$j$::jsonb) where id = 'P1.13.t033';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "vectors"}, "caption": "ω = 2π/T: shorter period, faster turning"}$j$::jsonb) where id = 'P1.13.t034';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "forces"}, "caption": "The slanted force: one part holds the weight, the other turns it"}$j$::jsonb) where id = 'P1.13.t035';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": "{m}", "show": "forces"}, "caption": "T cos θ = mg"}$j$::jsonb) where id = 'P1.13.t036';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": 1, "show": "forces"}, "caption": "At the top: mg = mv²/r at the slowest"}$j$::jsonb) where id = 'P1.13.t037';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": "{m}", "show": "forces"}, "caption": "Gravity fights the string at the bottom, helps at the top"}$j$::jsonb) where id = 'P1.13.t038';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 5, "v": "{v}", "m": 1, "show": "forces"}, "caption": "The road’s push changes on a curve"}$j$::jsonb) where id = 'P1.13.t039';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{=2.5*R}", "m": 1, "track": "ramp"}, "caption": "Height buys the speed it needs at the top of the loop"}$j$::jsonb) where id = 'P1.13.t040';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "forces"}, "caption": "Friction pulls the coin inwards"}$j$::jsonb) where id = 'P1.13.t041';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": 1, "show": "forces"}, "caption": "Wall pushes in; friction holds up"}$j$::jsonb) where id = 'P1.13.t042';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "m": "{m1}", "show": "forces"}, "caption": "Tension = the hanging weight"}$j$::jsonb) where id = 'P1.13.t043';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": "{m}", "show": "forces"}, "caption": "Inner string pulls both balls"}$j$::jsonb) where id = 'P1.13.t044';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 5, "v": "{v}", "m": 1, "show": "forces"}, "caption": "Friction provides mv²/r"}$j$::jsonb) where id = 'P1.13.t045';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": 4, "m": 1, "show": "forces"}, "caption": "T − mg = mv²/r"}$j$::jsonb) where id = 'P1.13.t046';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{L}", "v": 4, "m": "{m}", "show": "forces"}, "caption": "At the bottom: T = mg + mv²/L"}$j$::jsonb) where id = 'P1.13.t047';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "m": 1, "show": "forces"}, "caption": "Only the drop h below the tie point matters"}$j$::jsonb) where id = 'P1.13.t048';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "show": "vectors"}, "caption": "Magenta a always points to the centre; cyan v is along the tangent."}$j$::jsonb) where id = 'P1.13.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 3, "v": 5, "show": "vectors"}, "caption": "Same arrow length (speed), different arrow direction (velocity)."}$j$::jsonb) where id = 'P1.13.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "show": "vectors"}, "caption": "If the inward force vanished, the ball would follow the cyan arrow."}$j$::jsonb) where id = 'P1.13.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 5, "v": 8, "m": 1, "show": "forces"}, "caption": "The inward F here is friction from the road."}$j$::jsonb) where id = 'P1.13.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 2, "show": "vectors"}, "caption": "Slower turning → longer period."}$j$::jsonb) where id = 'P1.13.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 4, "v": 8, "show": "vectors"}, "caption": "At the same ω, a point twice as far out moves twice as fast."}$j$::jsonb) where id = 'P1.13.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "show": "forces"}, "caption": "F and v are always perpendicular."}$j$::jsonb) where id = 'P1.13.q007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "unit-circle", "params": {"angle": 360, "units": "rad"}, "caption": "One full turn = 2π rad."}$j$::jsonb) where id = 'P1.13.q008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 3, "v": 6, "show": "vectors"}, "caption": "v along the tangent, a towards the centre."}$j$::jsonb) where id = 'P1.13.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": 2, "v": 4, "show": "vectors"}, "caption": "ω = v/r = 2 rad/s, T = 2π/ω = π s."}$j$::jsonb) where id = 'P1.13.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "show": "vectors"}, "caption": "v = {v} m/s on radius {r} m: ω = {w} rad/s."}$j$::jsonb) where id = 'P1.13.t049';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{r}", "v": "{v}", "show": "vectors"}, "caption": "a = v² ÷ r = {a} m/s², towards the centre."}$j$::jsonb) where id = 'P1.13.t050';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "circular-motion", "params": {"r": "{=rB/100}", "v": "{vB}", "show": "vectors"}, "caption": "Same ω on one disk: the outer point moves faster."}$j$::jsonb) where id = 'P1.13.t051';
update topic_notes set body = $j$## Quick summary
- Every two masses attract each other with F = Gm₁m₂/d², d measured between their CENTRES. It is inverse-SQUARE (double d → ¼ of F), and the two pulls are equal and opposite.
- At a planet's surface g = GM/R². Above it g falls as 1/r²: at h = R it is g/4, at h = 4R it is g/25.
- Going DOWN a mine g gets smaller in a straight line, $g_d = g(1 - d/R)$, and is 0 at the centre: there a body still has its mass but weighs 0 N.
- For a satellite, gravity IS the centripetal force: GMm/r² = mv²/r, so v = √(GM/r) — higher orbits are slower and take much longer per lap.
- First cosmic velocity $v_1 = \sqrt{gR}$ ≈ 7.9 km/s puts a satellite in orbit just above the ground; escape velocity $v_e = \sqrt{2gR} = \sqrt{2}\,v_1$ ≈ 11.2 km/s frees it for ever.
- Kepler's third law: around one central body T² ∝ r³, so T ∝ r√r. Geostationary satellites have T = 24 h.

::w[orbit] {"mode": "force", "m1": 2, "m2": 1, "d": 2, "power": 2} || The two pulls are equal and opposite even though the masses differ. Double d and each arrow shrinks to a quarter.

## Key ideas
- Mass (kg) is the same everywhere; weight (N) = mg changes from planet to planet.
- 'Height h above the surface' → distance from the centre is R + h. At h = R the field is g/4, not g.
- Handy substitution: GM = gR² (lets you avoid G and the planet's mass).
- Astronauts in orbit feel weightless because they are in free fall together with their spacecraft — gravity is still about 90% of g there.
- Height and depth use DIFFERENT rules: above the surface g ∝ 1/r² (h = R → g/4, h = 4R → g/25); below it g ∝ r (half-way down → g/2).
- Launched at 7.9 km/s → circle just above the ground; between 7.9 and 11.2 km/s → an ellipse; 11.2 km/s or more → escapes. (With the app's g = 10 and R = 6.4×10⁶ m: 8 km/s and 8√2 km/s.)
- Escape velocity depends only on the planet (M and R), not on the mass of the thing being launched.

## See it move
::w[orbit] {"mode": "orbits", "r1": 2, "r2": 4, "show_ratio": true} || B is twice as far out: ¼ of A's acceleration, 1/√2 of its speed, and 2√2 times its period — B laps much more slowly.


## Formulas
:::formula
$$F = \frac{G m_1 m_2}{d^2}$$
Newton's law of gravitation: proportional to both masses, inverse-square in the distance.
- $F$: force (N)
- $G$: 6.67×10⁻¹¹ N·m²/kg²
- $m_1, m_2$: masses (kg)
- $d$: distance between centres (m)

**When:** Force between any two masses; ratio questions.
:::
:::formula
$$g = \frac{GM}{R^2}$$
Field strength (acceleration of free fall) at the surface of a planet of mass M and radius R.
- $g$: field strength (N/kg = m/s²)
- $M$: planet mass (kg)
- $R$: planet radius (m)

**When:** 'g on another planet', weight on another planet.
:::
:::formula
$$g' = g\frac{R^2}{(R + h)^2}$$
Field strength at height h above the surface: use the distance from the centre, R + h.
- $h$: height above the surface (m)

**When:** Gravity at a height / in orbit.
:::
:::formula
$$\frac{GMm}{r^2} = \frac{mv^2}{r} \Rightarrow v = \sqrt{\frac{GM}{r}},\; T = \frac{2\pi r}{v}$$
Circular orbit: gravity supplies the centripetal force. Bigger r → smaller v, larger T (T ∝ $r^{3/2}$).
- $r$: orbit radius from the planet's centre (m)
- $v$: orbital speed (m/s)
- $T$: period (s)

**When:** Satellite speeds, periods and comparisons.
:::
:::formula
$$GM = gR^2$$
Swap GM for gR² to get numbers you can handle without G.
- $R$: planet radius (m)

**When:** 'Take g = 10 m/s² and R = 6.4×10⁶ m' questions.
:::
:::formula
$$g_d = g\left(1 - \frac{d}{R}\right)$$
Below the surface only the mass INSIDE your radius pulls you, so g falls in a straight line to 0 at the centre.
- $g_d$: g at depth d (m/s²)
- $d$: depth below the surface (same unit as R)
- $R$: radius of the Earth

**When:** 'depth', 'mine', 'below the surface', 'centre of the Earth'.
:::
:::formula
$$v_1 = \sqrt{\frac{GM}{R}} = \sqrt{gR} \approx 7.9\ \text{km/s}$$
First cosmic velocity: the speed for a circular orbit just above the surface, the smallest launch speed that gives an orbit.
- $v_1$: first cosmic (orbital) velocity
- $R$: radius of the planet
- $g$: g at its surface

**When:** 'minimum speed to orbit close to the surface', 'first cosmic velocity'.
:::
:::formula
$$v_e = \sqrt{\frac{2GM}{R}} = \sqrt{2gR} = \sqrt{2}\,v_1 \approx 11.2\ \text{km/s}$$
Escape velocity: the launch speed that never falls back. Always √2 times the first cosmic velocity.
- $v_e$: escape velocity
- $M$: mass of the planet
- $R$: radius of the planet

**When:** 'escape', 'leave the planet for ever', 'second cosmic velocity'.
:::
:::formula
$$T = 2\pi\sqrt{\frac{r^3}{GM}} \;\Rightarrow\; T^2 \propto r^3$$
Kepler's third law: around the same central body, period² is proportional to orbit radius³. Radius ×4 → period ×8; radius ×9 → period ×27.
- $T$: period of the orbit
- $r$: orbit radius from the centre (r = R + h)
- $M$: mass of the central body

**When:** Comparing periods or radii of two satellites (or planets) of the SAME central body; geostationary satellites (T = 24 h).
:::
:::formula
$$W = mg = \frac{GMm}{R^2}$$
Weight is the planet’s gravitational pull on a mass m. For a satellite, its weight (mg at its height) is exactly the centripetal force that keeps it in orbit: mg = mv²/r.
- $W$: weight (N)
- $m$: mass (kg) — never changes
- $g$: field strength where the object is (N/kg)

**When:** Weight on another planet, at a height or in a mine; the force that holds a satellite in its orbit.
:::

## Worked example
:::example A planet has twice the Earth's mass and twice its radius. Taking g = 10 m/s² on the Earth, find g on the planet and the weight there of a 60 kg person.
---
1. g = GM/R², so g ∝ M/R².
2. g_planet / g_Earth = 2 / 2² = 1/2.
3. g_planet = 10 × ½ = 5 m/s².
4. Weight = mg = 60 × 5 = 300 N (the mass is still 60 kg).

**Answer:** 5 m/s², 300 N
:::

## Common mistakes
:::mistake
- Inverse instead of inverse-SQUARE (double d → ½ instead of ¼).
- Using the height above the surface as d instead of the distance from the centre (R + h).
- Thinking a bigger planet always has bigger g — the radius (squared) matters too.
- Thinking higher satellites move faster (they move SLOWER).
- Mixing up mass (kg, never changes) and weight (N = mg).
- Using the height rule (R/(R+h))² for a depth question, or 1 − d/R for a height question.
- Dropping the square root: v ∝ √(M/R), so 4 times the mass at the same radius gives 2 times the speed, not 4.
- Kepler: T ∝ r^(3/2), not T ∝ r. Radius ×9 → period ×27.
:::

## No-calculator tricks
:::tip
- Ratio trick: write the change as a fraction and square only the distance factor — (×3 distance) → ÷9.
- √(gR) for the Earth: 10 × 6.4×10⁶ = 6.4×10⁷ = 64×10⁶ → √ = 8×10³ m/s.
- √(6.4×10⁷ / 4) = 8000/2 = 4000 m/s: dividing r by 4 inside a root halves the speed.
- k^(3/2) = k√k: 4 → 8, 9 → 27, 16 → 64; and back: period ×8 → radius ×4, period ×27 → radius ×9.
- √2 ≈ 1.41, √27 = 3√3 ≈ 5.2. Escape speed = first cosmic speed × 1.41: 7.9 × 1.41 ≈ 11.2.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 14);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": "{=2*k}", "power": 2}, "caption": "Distance × {k|frac} → force × {rd|frac} (the arrows show the size of the pull)."}$j$::jsonb) where id = 'P1.14.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": "{A}", "m2": 1, "d": "{=2*B}", "power": 2}, "caption": "Planet mass × {A|frac}, radius × {B|frac}: surface pull × {f|frac}."}$j$::jsonb) where id = 'P1.14.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": "{k}", "show_ratio": true}, "caption": "A is at the surface (r = R), B is {k}R from the centre: g at B is 1/{=k^2} of g at the surface."}$j$::jsonb) where id = 'P1.14.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1.1, "r2": "{rB}", "show_ratio": true}, "caption": "B's orbit is {k} times wider: it moves slower and takes {Tr|surd} times as long per lap."}$j$::jsonb) where id = 'P1.14.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": "{rk}", "show_ratio": true}, "caption": "The skimming orbit (r = R) needs 8 km/s; at {k}R the satellite moves at {v} m/s."}$j$::jsonb) where id = 'P1.14.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 4}, "caption": "At twice the distance each pull is a quarter as strong."}$j$::jsonb) where id = 'P1.14.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 8, "m2": 0.5, "d": 3}, "caption": "Very different masses, equal and opposite pulls."}$j$::jsonb) where id = 'P1.14.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 4}, "caption": "Weight is a gravitational force — it depends on the place, the mass does not."}$j$::jsonb) where id = 'P1.14.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 2, "r2": 5}, "caption": "The outer satellite crawls; the inner one laps it again and again."}$j$::jsonb) where id = 'P1.14.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1.1, "r2": 3}, "caption": "The inward arrow (gravity) is still there in orbit."}$j$::jsonb) where id = 'P1.14.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": 2}, "caption": "h = R above the surface means r = 2R from the centre: g/4."}$j$::jsonb) where id = 'P1.14.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 3, "m2": 1, "d": 3}, "caption": "Same G for every pair of masses."}$j$::jsonb) where id = 'P1.14.q007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1.2, "r2": 6.6}, "caption": "A geostationary orbit is about 6.6 Earth radii from the centre — far out, slow, long period."}$j$::jsonb) where id = 'P1.14.q008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 2, "m2": 1, "d": 3}, "caption": "Equal and opposite pulls, ∝ m₁m₂/d²."}$j$::jsonb) where id = 'P1.14.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1.5, "r2": 6}, "caption": "r_B = 4r_A: speed ÷ 2, period × 8, acceleration ÷ 16."}$j$::jsonb) where id = 'P1.14.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "(x<=1)*x + (x>1)/(x*x + (x<=1))", "fn2": "1 - {d}/6400 + 0*x", "xmin": 0, "xmax": 3, "ymin": 0, "ymax": 1.2}, "caption": "x = distance from the centre in Earth radii, y = g as a fraction of the surface value. Inside (x < 1) the line is straight: g ∝ r. {d} km deep means r = {rr}R, so g = {gd} m/s² (orange line)."}$j$::jsonb) where id = 'P1.14.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "1/sqrt(x)", "fn2": "sqrt(2)/sqrt(x)", "xmin": 1, "xmax": 6, "ymin": 0, "ymax": 1.6}, "caption": "x = orbit radius in planet radii, y = speed as a fraction of the first cosmic velocity. Lower curve: circular-orbit speed √(GM/r). Upper curve: escape speed √(2GM/r), always √2 times higher."}$j$::jsonb) where id = 'P1.14.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "sqrt(x)", "xmin": 0, "xmax": 9, "ymin": 0, "ymax": 3.2}, "caption": "x = M/R of the planet compared with the Earth's, y = how many times faster its escape (or orbit) speed is. Here M/R is {f} times the Earth's → {q} times the speed."}$j$::jsonb) where id = 'P1.14.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": "{k}", "show_ratio": true}, "caption": "B's orbit is {k} times wider than A's: its lap takes {k} × √{k} = {P} times as long."}$j$::jsonb) where id = 'P1.14.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "Pull grows with mass, falls with distance²"}$j$::jsonb) where id = 'P1.14.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": 2, "show_ratio": false}, "caption": "Further out, weaker field"}$j$::jsonb) where id = 'P1.14.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": 2, "show_ratio": false}, "caption": "Inner orbit = faster"}$j$::jsonb) where id = 'P1.14.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "g at the surface fixes GM"}$j$::jsonb) where id = 'P1.14.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": 2, "show_ratio": false}, "caption": "Orbit just above the surface"}$j$::jsonb) where id = 'P1.14.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": 2, "show_ratio": false}, "caption": "Escape = √2 × orbit speed"}$j$::jsonb) where id = 'P1.14.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": "{=min(Rr, 4)}", "show_ratio": true}, "caption": "Bigger orbit, much longer period"}$j$::jsonb) where id = 'P1.14.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": 2, "show_ratio": false}, "caption": "Same orbit, same speed"}$j$::jsonb) where id = 'P1.14.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "Scale each factor separately"}$j$::jsonb) where id = 'P1.14.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "Weight = the planet’s pull on the mass"}$j$::jsonb) where id = 'P1.14.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t030';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t031';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t032';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t033';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t034';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t035';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t036';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t037';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t038';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t039';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t040';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t041';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t042';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t043';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t044';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t045';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t046';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t047';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t048';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t049';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t050';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t051';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t052';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t053';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t054';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t055';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t056';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t057';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t058';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t059';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t074';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t075';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t076';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t060';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t061';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t062';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t063';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t064';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t065';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 3, "op": "add"}, "caption": "Add the pulls as vectors"}$j$::jsonb) where id = 'P1.14.t066';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t067';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t068';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t069';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t070';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t071';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t072';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t073';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t077';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t078';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t079';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t080';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t081';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t082';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t083';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t084';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t085';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t086';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t087';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t088';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t089';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t090';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t091';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t092';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t093';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t094';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t095';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t096';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t097';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t098';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t099';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t100';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t101';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t102';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "3-4-5"}$j$::jsonb) where id = 'P1.14.t103';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t104';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t105';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t106';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t107';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t108';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t109';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t110';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 3, "power": 2}, "caption": "Gravity gives the centripetal force"}$j$::jsonb) where id = 'P1.14.t111';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t112';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.3, "L": 1}, "caption": "T ∝ 1/√g"}$j$::jsonb) where id = 'P1.14.t113';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 2, "power": 2}, "caption": "F ∝ 1/r²"}$j$::jsonb) where id = 'P1.14.t114';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 45, "h0": 0}, "caption": "Range ∝ 1/g"}$j$::jsonb) where id = 'P1.14.t115';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "(x<=1)*x + (x>1)/(x*x + (x<=1))", "xmin": 0, "xmax": 3, "ymin": 0, "ymax": 1.2}, "caption": "g (as a fraction of the surface value) against distance from the centre in Earth radii: it is 0 at the centre."}$j$::jsonb) where id = 'P1.14.q009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "1/sqrt(x)", "fn2": "sqrt(2)/sqrt(x)", "xmin": 1, "xmax": 6, "ymin": 0, "ymax": 1.6}, "caption": "At every distance the escape speed (upper curve) is √2 times the circular-orbit speed (lower curve)."}$j$::jsonb) where id = 'P1.14.q010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "(x<=1)*x + (x>1)/(x*x + (x<=1))", "xmin": 0, "xmax": 3, "ymin": 0, "ymax": 1.2}, "caption": "Straight line inside the Earth (x < 1), inverse-square curve outside."}$j$::jsonb) where id = 'P1.14.q011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 1, "r2": 2.5, "show_ratio": false}, "caption": "Faster than the circular-orbit speed but slower than escape speed: the orbit stretches outwards."}$j$::jsonb) where id = 'P1.14.q012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "orbits", "r1": 2, "r2": 4, "show_ratio": true}, "caption": "Double the radius → period × 2√2: T² × 8 and r³ × 8, so T²/r³ is unchanged."}$j$::jsonb) where id = 'P1.14.q013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "sqrt(x)", "xmin": 0, "xmax": 9, "ymin": 0, "ymax": 3.2}, "caption": "Escape speed grows as √(M/R) of the planet; the launched object's mass does not appear."}$j$::jsonb) where id = 'P1.14.q014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "book-on-table", "show": "forces", "m": "{m}"}, "caption": "Same mass, smaller g → smaller weight."}$j$::jsonb) where id = 'P1.14.t116';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": "{k}", "power": 2}, "caption": "{k} times as far → 1/{=k*k} of the force."}$j$::jsonb) where id = 'P1.14.t117';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": 1, "power": 2}, "caption": "Below the surface only the part of the Earth deeper than you pulls: g_d = g(1 − d/R)."}$j$::jsonb) where id = 'P1.14.t118';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": "{M}", "m2": 1, "d": "{k}", "power": 2}, "caption": "Mass × {M}, radius × {k}: g changes by {M} ÷ {=k*k}."}$j$::jsonb) where id = 'P1.14.t119';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "orbit", "params": {"mode": "force", "m1": 1, "m2": 1, "d": "{k}", "power": 2}, "caption": "v₁ = √(gR): g × {q} and R × {k} give v₁ × {r}."}$j$::jsonb) where id = 'P1.14.t120';
update topic_notes set body = $j$## Quick summary
- SHM is a back-and-forth motion where the restoring force always points to the centre (equilibrium) and grows with the distance from it: F = −kx.
- Period T = time for one full oscillation; frequency f = 1/T = oscillations per second (Hz); angular frequency ω = 2πf = 2π/T.
- Mass on a spring: T = 2π√(m/k). Simple pendulum (small swings): T = 2π√(L/g). Neither depends on the amplitude.
- At the centre: speed is maximum (v = Aω), acceleration is zero. At the ends: speed is zero, acceleration is maximum (a = Aω²).

::w[shm] {"system": "spring", "A": 0.2, "k": 100, "m": 1} || Spring: KE is greatest as the block passes x = 0; at the ends all the energy is in the spring. Drag m: 4× the mass doubles T.

## Key ideas
- f and T are reciprocals: T = 0.5 s → f = 2 Hz.
- Spring: 4 × the mass → 2 × the period. Pendulum: 4 × the length → 2 × the period; the bob's mass doesn't matter.
- Energy swaps between KE and PE; the total stays constant (no friction).
- Pendulum on the Moon (smaller g) swings more slowly: longer period.

## See it move
::w[shm] {"system": "pendulum", "A": 0.2, "L": 1} || Pendulum: T = 2π√(L/g) ≈ 2 s for L = 1 m. Change L (not the mass) to change the period.


## Formulas
:::formula
$$f = \frac{1}{T},\quad \omega = 2\pi f = \frac{2\pi}{T}$$
Frequency, period and angular frequency.
- $T$: period (s)
- $f$: frequency (Hz)
- $\omega$: angular frequency (rad/s)

**When:** Converting between T, f and ω.
:::
:::formula
$$T = 2\pi\sqrt{\frac{m}{k}}$$
Period of a mass on a spring.
- $m$: mass (kg)
- $k$: spring constant (N/m)

**When:** Spring oscillators.
:::
:::formula
$$T = 2\pi\sqrt{\frac{L}{g}}$$
Period of a simple pendulum (small swings).
- $L$: string length (m)
- $g$: 10 m/s²

**When:** Pendulums; 'take π² ≈ g' tricks.
:::
:::formula
$$v_{max} = A\omega,\quad a_{max} = A\omega^2$$
Largest speed (at the centre) and largest acceleration (at the ends).
- $A$: amplitude (m)

**When:** Maximum speed / acceleration questions.
:::
:::formula
$$F = -kx$$
Restoring force: proportional to the displacement and opposite to it.
- $x$: displacement from equilibrium (m)

**When:** Deciding whether a motion is SHM; direction of the force/acceleration.
:::

## Worked example
:::example A particle in SHM has period 0.5 s and amplitude 0.1 m. Find its frequency, angular frequency and maximum speed.
---
1. f = 1/T = 1/0.5 = 2 Hz.
2. ω = 2πf = 4π rad/s.
3. v_max = Aω = 0.1 × 4π = 0.4π m/s ≈ 1.26 m/s.

**Answer:** 2 Hz, 4π rad/s, 0.4π m/s
:::

## Common mistakes
:::mistake
- Saying f = T (they are reciprocals).
- Mixing up ω (rad/s) and f (Hz): ω = 2πf.
- Writing T = 2π√(k/m) (upside down).
- Thinking a heavier pendulum bob swings with a different period.
:::

## No-calculator tricks
:::tip
- With π² ≈ 10 and g = 10: a 1 m pendulum has T ≈ 2 s.
- √(m/k): 0.4/40 = 0.01 → 0.1 → T = 0.2π s.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 15);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": "{=min(1000, 40/T^2)}", "m": 1}, "caption": "Period T = {T} s → f = {f} Hz."}$j$::jsonb) where id = 'P1.15.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": "{Ls}"}, "caption": "L = {Ls} m → T = 2√L = {Ts} s (π² = 10)."}$j$::jsonb) where id = 'P1.15.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": "{k}", "m": "{m}"}, "caption": "m = {m} kg, k = {k} N/m → T = {T} s (π² = 10)."}$j$::jsonb) where id = 'P1.15.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{A}", "k": "{k}", "m": "{m}"}, "caption": "ω = √(k/m) = {w} rad/s."}$j$::jsonb) where id = 'P1.15.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{A}", "k": "{=min(1000, 40/T^2)}", "m": 1}, "caption": "Amplitude {A} m, period {T} s."}$j$::jsonb) where id = 'P1.15.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": "{k}", "m": "{m}"}, "caption": "Spring–mass oscillation"}$j$::jsonb) where id = 'P1.15.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": "{L}"}, "caption": "Longer string → slower swing"}$j$::jsonb) where id = 'P1.15.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{A}", "k": "{=w*w}", "m": 1}, "caption": "Speed peaks at the centre"}$j$::jsonb) where id = 'P1.15.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{=x/100}", "k": "{k}", "m": 1}, "caption": "Pulled further → pulled back harder"}$j$::jsonb) where id = 'P1.15.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": "{L}"}, "caption": "Heavy or light: same swing"}$j$::jsonb) where id = 'P1.15.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 40, "m": 1}, "caption": "T ∝ √m"}$j$::jsonb) where id = 'P1.15.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.1, "k": 40, "m": 1}, "caption": "{n} oscillations in {tt} s."}$j$::jsonb) where id = 'P1.15.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{=xc/100}", "k": "{k}", "m": "{m}"}, "caption": "Further from the centre → bigger pull back → bigger a."}$j$::jsonb) where id = 'P1.15.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{=Ac/100}", "k": 40, "m": 1}, "caption": "One period: end → other end → back = 4A."}$j$::jsonb) where id = 'P1.15.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": "{Ls}"}, "caption": "Released at one side: fastest at the centre, after T/4."}$j$::jsonb) where id = 'P1.15.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": 1}, "caption": "Weaker g pulls the bob back more gently: a longer period."}$j$::jsonb) where id = 'P1.15.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.1, "k": 40, "m": 1}, "caption": "Stiffer spring → shorter period: T ∝ 1/√k."}$j$::jsonb) where id = 'P1.15.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.05, "k": 100, "m": 1}, "caption": "At rest kx = mg, so m/k = x/g."}$j$::jsonb) where id = 'P1.15.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": "{Lp}"}, "caption": "Weaker g → longer period → fewer ticks."}$j$::jsonb) where id = 'P1.15.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Watch the KE bar fill as the block passes x = 0."}$j$::jsonb) where id = 'P1.15.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.3, "k": 100, "m": 1}, "caption": "The spring pulls back harder the more it is stretched."}$j$::jsonb) where id = 'P1.15.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": 1}, "caption": "Change L, not the mass, to change T."}$j$::jsonb) where id = 'P1.15.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 4}, "caption": "m = 4 kg: twice the period of m = 1 kg."}$j$::jsonb) where id = 'P1.15.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": 6}, "caption": "Same effect as a much longer string on Earth."}$j$::jsonb) where id = 'P1.15.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "The 'total' bar never changes."}$j$::jsonb) where id = 'P1.15.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.2, "k": 100, "m": 1}, "caption": "Speed max at the centre, acceleration max at the ends."}$j$::jsonb) where id = 'P1.15.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": 1}, "caption": "T = 2π√(L/g)."}$j$::jsonb) where id = 'P1.15.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "pendulum", "A": 0.2, "L": "{=LA/100}"}, "caption": "More swings in the same time → shorter string."}$j$::jsonb) where id = 'P1.15.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{=Acm/100}", "k": "{k}", "m": "{m}"}, "caption": "Largest pull at the ends: F = kA."}$j$::jsonb) where id = 'P1.15.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{=A/100}", "k": "{k}", "m": "{m}"}, "caption": "At {x} cm the spring holds ½kx²; the rest of ½kA² is kinetic energy."}$j$::jsonb) where id = 'P1.15.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{A}", "k": "{=m*w*w}", "m": "{m}"}, "caption": "Fastest at the centre ({vm} m/s); the acceleration is largest at the ends."}$j$::jsonb) where id = 'P1.15.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.1, "k": "{k}", "m": "{m}"}, "caption": "One end → centre is a quarter of a full oscillation."}$j$::jsonb) where id = 'P1.15.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.1, "k": 100, "m": 1}, "caption": "The further from the rest position, the harder it pushes back."}$j$::jsonb) where id = 'P1.15.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.1, "k": 100, "m": 1}, "caption": "One full oscillation takes {T} s, so {f} oscillations happen each second."}$j$::jsonb) where id = 'P1.15.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": 0.1, "k": 100, "m": 1}, "caption": "Heavier mass → slower oscillation."}$j$::jsonb) where id = 'P1.15.t027';
update topic_notes set body = $j$## Quick summary
- A mechanical wave carries ENERGY through a material (string, water, air) without carrying the material along: each particle just oscillates in place.
- Transverse wave: particles move at 90° to the wave's direction (waves on a string). Longitudinal wave: particles move along the wave's direction (sound).
- Wavelength λ = distance between neighbouring crests (or compressions). Frequency f = waves per second, set by the SOURCE. Period T = 1/f.
- Wave speed v = fλ: in one period the wave moves forward exactly one wavelength.

::w[wave] {"type": "transverse", "f": 2, "lambda": 2, "A": 1} || The wave shape moves right at v = fλ, but the orange particle only moves up and down.

## Key ideas
- Sound in air travels at about 340 m/s; it cannot travel through a vacuum.
- When a wave enters a new medium its frequency stays the same; its speed and wavelength change.
- Crest to the NEXT crest = λ; crest to the nearest trough = λ/2.
- Two waves meeting in step (path difference = whole number of λ) add up: constructive interference; half a wavelength out of step cancel: destructive.

## See it move
::w[wave] {"type": "longitudinal", "f": 2, "lambda": 2} || Sound: compressions travel along, while each layer of air just shuffles back and forth.


## Formulas
:::formula
$$v = f\lambda$$
Wave speed = frequency × wavelength.
- $v$: wave speed (m/s)
- $f$: frequency (Hz)
- $\lambda$: wavelength (m)

**When:** Every wave calculation.
:::
:::formula
$$T = \frac{1}{f},\quad v = \frac{\lambda}{T}$$
Period and frequency are reciprocals; speed = wavelength ÷ period.
- $T$: period (s)

**When:** When the period is given instead of the frequency.
:::
:::formula
$$v_{sound} \approx 340\ \text{m/s}$$
Speed of sound in air (room temperature).
- $v_{sound}$: speed of sound

**When:** Sound questions that don't give the speed.
:::
:::formula
$$\Delta r = n\lambda \;(\text{loud}),\quad \Delta r = (n + \tfrac{1}{2})\lambda \;(\text{quiet})$$
Interference of two in-phase sources: path difference decides loud or quiet.
- $\Delta r$: path difference (m)
- $n$: 0, 1, 2, …

**When:** Two speakers / two dippers in water.
:::

## Worked example
:::example A wave has frequency 170 Hz and wavelength 2 m. What is its speed? What is its period?
---
1. v = fλ = 170 × 2 = 340 m/s.
2. T = 1/f = 1/170 s ≈ 0.0059 s.

**Answer:** 340 m/s; 1/170 s
:::

## Common mistakes
:::mistake
- Writing v = f/λ instead of v = fλ.
- Mixing up period and frequency.
- Taking crest-to-trough as a whole wavelength (it is λ/2).
- Thinking the particles of the medium travel along with the wave.
:::

## No-calculator tricks
:::tip
- 340 = 2 × 170 = 4 × 85: λ for 170 Hz sound is 2 m, for 85 Hz it is 4 m.
- λ = v/f: 340/680 = 0.5 m.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 16);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": "{=min(50, f)}", "lambda": "{=min(20, lam)}"}, "caption": "λ = {lam} m, f = {f} Hz → v = {v} m/s."}$j$::jsonb) where id = 'P1.16.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "longitudinal", "f": 2, "lambda": "{=min(20, max(0.5, lam))}"}, "caption": "Sound is longitudinal: compressions {lam} m apart."}$j$::jsonb) where id = 'P1.16.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 0.5, "lambda": "{lam}"}, "caption": "One bob of the boat = one wave passing: T."}$j$::jsonb) where id = 'P1.16.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": "{f}", "lambda": "{=min(20, lam)}"}, "caption": "Crest to crest = λ = {lam} m."}$j$::jsonb) where id = 'P1.16.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 1, "lambda": "{=2*dr}"}, "caption": "Quiet when one path is half a wavelength longer: Δr = {dr} m = ½λ."}$j$::jsonb) where id = 'P1.16.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": "{=min(50, 1/T)}", "lambda": "{=min(20, lam)}"}, "caption": "One wavelength per period"}$j$::jsonb) where id = 'P1.16.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 5, "lambda": "{lam}"}, "caption": "Count the wavelengths in the path difference"}$j$::jsonb) where id = 'P1.16.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": "{fr}", "lambda": "{=min(20, lr)}"}, "caption": "Same frequency, different wavelength"}$j$::jsonb) where id = 'P1.16.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 5, "lambda": "{=min(20, lam)}"}, "caption": "Faster shaking, shorter waves"}$j$::jsonb) where id = 'P1.16.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 5, "lambda": 2}, "caption": "Sound: v ≈ 340 m/s in air"}$j$::jsonb) where id = 'P1.16.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "longitudinal", "f": 1, "lambda": 2}, "caption": "Light: instant. Sound: 340 m every second."}$j$::jsonb) where id = 'P1.16.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "longitudinal", "f": 1, "lambda": 2}, "caption": "Down and back up: the depth is half the path."}$j$::jsonb) where id = 'P1.16.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 1, "lambda": "{lam}"}, "caption": "Compare points {dx} m apart: {k} wavelengths."}$j$::jsonb) where id = 'P1.16.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "longitudinal", "f": 1, "lambda": 2}, "caption": "Each echo: there and back to ONE cliff."}$j$::jsonb) where id = 'P1.16.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "longitudinal", "f": 1, "lambda": 2}, "caption": "Sound goes out and back while the car moves closer."}$j$::jsonb) where id = 'P1.16.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 1, "lambda": "{lam}"}, "caption": "Δr changes by 2 m for every 1 m you walk along the line."}$j$::jsonb) where id = 'P1.16.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "longitudinal", "f": 2, "lambda": 2}, "caption": "Layers of air bunch up and spread out."}$j$::jsonb) where id = 'P1.16.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 1, "lambda": 3}, "caption": "Watch the orange particle: it only goes up and down."}$j$::jsonb) where id = 'P1.16.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "longitudinal", "f": 2, "lambda": 2}, "caption": "No particles → nothing to compress."}$j$::jsonb) where id = 'P1.16.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 2, "lambda": 3}, "caption": "Same f; a faster medium stretches λ."}$j$::jsonb) where id = 'P1.16.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 1, "lambda": 2}, "caption": "Shift by one whole λ and the wave lines up with itself."}$j$::jsonb) where id = 'P1.16.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 4, "lambda": 2}, "caption": "f = 4 Hz."}$j$::jsonb) where id = 'P1.16.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 2, "lambda": 2}, "caption": "v = fλ."}$j$::jsonb) where id = 'P1.16.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "longitudinal", "f": 2, "lambda": 2}, "caption": "Same frequency, new speed → new wavelength."}$j$::jsonb) where id = 'P1.16.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": "{=min(50, f)}", "lambda": "{=min(20, lam)}"}, "caption": "Half a wavelength apart: one goes up while the other goes down."}$j$::jsonb) where id = 'P1.16.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": "{=min(50, f)}", "lambda": "{=min(20, lam)}"}, "caption": "v = {v} m/s, crests {lam} m apart → {f} crests a second."}$j$::jsonb) where id = 'P1.16.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "wave", "params": {"type": "transverse", "f": 5, "lambda": 4}, "caption": "v = fλ: one wavelength passes every period."}$j$::jsonb) where id = 'P1.16.t019';
update topic_notes set body = $j$## Quick summary
- Uniform (constant) acceleration means the velocity changes by the SAME amount every second.
- Five quantities describe the motion: u (start velocity), v (end velocity), a (acceleration), t (time) and s (displacement).
- Each equation leaves out exactly one of the five, so choose the equation that skips the quantity you are not given and not asked for.
- On a v–t graph the line is straight: its slope is a and the area under it is s.

::w[motion-graph] {"mode": "both", "u": 2, "a": 2, "t_end": 6} || Drag a: the v–t line gets steeper (slope = a). The shaded area under the v–t line is the distance covered.

## Key ideas
- a = (v − u)/t: the change in velocity per second.
- Displacement s is the area under the v–t graph (a trapezium for constant acceleration).
- Average velocity = (u + v)/2 — this only works because the acceleration is constant.
- Pick a positive direction. Anything pointing the other way (e.g. braking) gets a minus sign.
- Starting from rest means u = 0; coming to rest means v = 0.

## See it move
::w[motion-graph] {"mode": "v-t", "u": 12, "a": -3, "t_end": 4} || Braking: the line goes DOWN (a is negative). It reaches v = 0 after t = u/a = 4 s; the area is the stopping distance.


## Formulas
:::formula
$$v = u + at$$
End velocity = start velocity + (velocity gained each second × number of seconds).
- $v$: final velocity (m/s)
- $u$: initial velocity (m/s)
- $a$: acceleration (m/s²)
- $t$: time (s)

**When:** You know three of u, v, a, t and displacement is not involved.
:::
:::formula
$$s = ut + \frac{1}{2}at^2$$
Distance = what you would cover at the start speed (ut) + the extra covered because you keep speeding up (½at²).
- $s$: displacement (m)
- $u$: initial velocity (m/s)
- $a$: acceleration (m/s²)
- $t$: time (s)

**When:** The final velocity v is not given and not asked.
:::
:::formula
$$v^2 = u^2 + 2as$$
Links speeds and distance without needing the time.
- $v$: final velocity (m/s)
- $u$: initial velocity (m/s)
- $a$: acceleration (m/s²)
- $s$: displacement (m)

**When:** The time t is not given and not asked (e.g. braking distances).
:::
:::formula
$$s = \frac{u + v}{2}\,t$$
Distance = average velocity × time.
- $s$: displacement (m)
- $u$: initial velocity (m/s)
- $v$: final velocity (m/s)
- $t$: time (s)

**When:** The acceleration a is not given and not asked.
:::

## Worked example
:::example A car moving at 4 m/s accelerates uniformly at 2 m/s² for 5 s. How far does it travel?
---
1. Known: u = 4 m/s, a = 2 m/s², t = 5 s. Unknown: s. v is not involved → use s = ut + ½at².
2. ut = 4 × 5 = 20 m.
3. ½at² = ½ × 2 × 5² = 25 m.
4. s = 20 + 25 = 45 m.

**Answer:** 45 m
:::

## Common mistakes
:::mistake
- Forgetting u when the object does not start from rest.
- Forgetting the ½ in s = ut + ½at² (gives double the extra distance).
- Using s = vt when the speed is changing.
- Giving the final speed when the question asks for distance (height of the v–t line vs area under it).
- Braking: a car stops before the time in the question — after it stops it does NOT go backwards.
:::

## No-calculator tricks
:::tip
- a × t first, then add u: fewer carries.
- ½at²: halve whichever of a or t² is even first (½ × 3 × 4² = 3 × 8 = 24).
- From rest, distances in successive seconds go 1 : 3 : 5 : 7 … (times a/2).
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 2);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{t}"}, "caption": "The slope of the line is a = {a} m/s²: the speed rises {a} m/s every second, from {u} to {v} m/s."}$j$::jsonb) where id = 'P1.2.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{t}"}, "caption": "Shaded area = rectangle {ut} m + triangle {half} m = {s} m."}$j$::jsonb) where id = 'P1.2.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{ta}"}, "caption": "The area under the line between {u} and {v} m/s is the distance covered."}$j$::jsonb) where id = 'P1.2.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{n}"}, "caption": "Second number {n} is the last 1-second strip of this triangle: {total} − {before} = {sn} m."}$j$::jsonb) where id = 'P1.2.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-a}", "t_end": "{tstop}"}, "caption": "The line hits v = 0 at t = {tstop} s. The triangle's area {s} m is the whole braking distance."}$j$::jsonb) where id = 'P1.2.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=(v-u)/t}", "t_end": "{t}"}, "caption": "Trapezium area = ({u} + v)/2 × {t} = {s} m."}$j$::jsonb) where id = 'P1.2.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{t}", "highlight": "area"}, "caption": "The distance is the area under the v–t line"}$j$::jsonb) where id = 'P1.2.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{=(v-u)/a}", "highlight": "area"}, "caption": "Speeding up from u to v"}$j$::jsonb) where id = 'P1.2.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=(v-u)/t}", "t_end": "{t}", "highlight": "area"}, "caption": "The area of the trapezium = average speed × time"}$j$::jsonb) where id = 'P1.2.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{t}", "highlight": "area"}, "caption": "Area under the v–t line = distance; no mass anywhere"}$j$::jsonb) where id = 'P1.2.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{=k*u}", "a": "{=-a}", "t_end": "{=k*u/a}", "highlight": "area"}, "caption": "Twice the speed: the triangle is twice as tall AND twice as wide"}$j$::jsonb) where id = 'P1.2.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": 0, "t_end": "{tr}"}, "caption": "Flat part: reaction time. Then the braking slope."}$j$::jsonb) where id = 'P1.2.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{t1}"}, "caption": "Triangle, then a flat line"}$j$::jsonb) where id = 'P1.2.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": 2, "t_end": 4}, "caption": "Each block of time adds a bigger strip of area"}$j$::jsonb) where id = 'P1.2.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-a}", "t_end": "{t}"}, "caption": "The line goes below zero: it is rolling back"}$j$::jsonb) where id = 'P1.2.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{v}", "a": "{=-a}", "t_end": "{=v/a}"}, "caption": "Triangle area = braking distance"}$j$::jsonb) where id = 'P1.2.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{=u/a}"}, "caption": "From u to 2u"}$j$::jsonb) where id = 'P1.2.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 10, "a": -2, "t_end": 5}, "caption": "The first half of the speed takes ¾ of the road"}$j$::jsonb) where id = 'P1.2.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-a}", "t_end": "{=u/a}"}, "caption": "The last second is a small triangle at the end"}$j$::jsonb) where id = 'P1.2.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{t}"}, "caption": "Car line crosses the lorry’s flat line at v/a; areas match at 2v/a"}$j$::jsonb) where id = 'P1.2.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{t}"}, "caption": "Area under the line = the train’s length"}$j$::jsonb) where id = 'P1.2.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": 0, "t_end": "{tr}"}, "caption": "Flat part first, then braking must fit in the rest"}$j$::jsonb) where id = 'P1.2.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a1}", "t_end": "{t1}"}, "caption": "Up the slope, then down to zero"}$j$::jsonb) where id = 'P1.2.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{=2*T}"}, "caption": "Two strips of equal width: the second is aT² bigger"}$j$::jsonb) where id = 'P1.2.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": 2, "t_end": "{=3*k}"}, "caption": "Halfway in distance comes after halfway in time"}$j$::jsonb) where id = 'P1.2.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": -5, "t_end": "{=u/5}"}, "caption": "Half the area left ≠ half the speed"}$j$::jsonb) where id = 'P1.2.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 2, "a": 2, "t_end": 5, "highlight": "area"}, "caption": "Shaded area = displacement."}$j$::jsonb) where id = 'P1.2.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 1, "a": 3, "t_end": 4, "highlight": "slope"}, "caption": "Slope = Δv/Δt = a."}$j$::jsonb) where id = 'P1.2.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": -2, "a": -2, "t_end": 4}, "caption": "v goes from −2 to −10 m/s: the size of v grows, so it speeds up (in the negative direction)."}$j$::jsonb) where id = 'P1.2.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "both", "u": 3, "a": 2, "t_end": 5}, "caption": "The same motion seen as x–t and v–t."}$j$::jsonb) where id = 'P1.2.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": 2, "t_end": 3, "highlight": "area"}, "caption": "Each 1-second strip of the triangle is bigger than the last: 1, 3, 5 units."}$j$::jsonb) where id = 'P1.2.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 0, "a": 2, "t_end": 6}, "caption": "The x–t graph is a parabola: at 6 s the distance is 4× the distance at 3 s."}$j$::jsonb) where id = 'P1.2.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 20, "a": -5, "t_end": 4}, "caption": "The triangle's area equals a rectangle of height 10 m/s (the average) over the same time."}$j$::jsonb) where id = 'P1.2.q007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "both", "u": 0, "a": 2, "t_end": 6}, "caption": "From rest: the v–t line is straight, the x–t curve is a parabola."}$j$::jsonb) where id = 'P1.2.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 20, "a": -5, "t_end": 4}, "caption": "Braking from 20 m/s at 5 m/s²: stops at t = 4 s after 40 m."}$j$::jsonb) where id = 'P1.2.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{vA}", "a": "{a}", "t_end": "{=t1+t2}"}, "caption": "Two strips with the same area ({d} m): the narrower one is the later, faster one."}$j$::jsonb) where id = 'P1.2.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{T}"}, "caption": "The strip from {=n-1} s to {n} s has area {d} m; the whole triangle is the answer."}$j$::jsonb) where id = 'P1.2.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a1}", "t_end": "{t1}"}, "caption": "Speeding up to {v} m/s in {t1} s; braking takes the other {=T-t1} s."}$j$::jsonb) where id = 'P1.2.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{t}"}, "caption": "The speed grows by {a} m/s every second; the area under the line is the distance."}$j$::jsonb) where id = 'P1.2.t030';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": 1, "t_end": "{=w-u}"}, "caption": "Each stretch’s distance goes with its change in v²."}$j$::jsonb) where id = 'P1.2.t031';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-a}", "t_end": "{t}"}, "caption": "From {u} m/s down to 0 in {t} s; the triangle’s area is the distance."}$j$::jsonb) where id = 'P1.2.t032';
update topic_notes set body = $j$## Quick summary
- Vertical motion is just uniformly accelerated motion with a = g = 10 m/s² (CSCA questions tell you to take g = 10).
- Falling DOWN from rest: replace u with 0 and a with g → v = gt, h = ½gt², v² = 2gh.
- Going UP: gravity slows the object, so a = −g → v = u − gt, h = ut − ½gt², v² = u² − 2gh.
- At the highest point the velocity is 0 for an instant, but the acceleration is still g downwards.
- Without air resistance, every object falls with the same g — heavy or light.

::w[free-fall] {"v0": 0, "h0": 45, "g": 10} || Dropped from 45 m: strobe every 0.5 s. The gaps grow because the speed grows; it lands after 3 s at 30 m/s.

## Key ideas
- Time up = time down (when it lands at the height it was thrown from).
- It comes back to the hand with the same speed it was thrown at, just pointing down.
- From rest the distances in each second go 5, 15, 25, 35 … m (ratio 1 : 3 : 5 : 7).
- Handy heights: 5 m → 1 s, 20 m → 2 s, 45 m → 3 s, 80 m → 4 s, 125 m → 5 s, 180 m → 6 s.

## See it move
::w[free-fall] {"v0": 20, "h0": 0, "g": 10} || Thrown up at 20 m/s: 2 s up to 20 m, 2 s back down, lands at 20 m/s. Drag v₀ and watch H = v₀²/20.


## Formulas
:::formula
$$v = gt$$
Falling from rest: the speed grows by 10 m/s every second.
- $v$: speed after falling (m/s)
- $g$: 10 m/s²
- $t$: time falling (s)

**When:** Dropped from rest, asking for the speed after a time.
:::
:::formula
$$h = \frac{1}{2}gt^2$$
Falling from rest: distance fallen grows with the SQUARE of the time.
- $h$: distance fallen (m)
- $g$: 10 m/s²
- $t$: time (s)

**When:** Dropped from rest; height ↔ time.
:::
:::formula
$$v^2 = 2gh$$
Falling from rest: landing speed from the height, no time needed.
- $v$: speed (m/s)
- $h$: height fallen (m)

**When:** Dropped from rest; height ↔ speed.
:::
:::formula
$$v = u - gt,\quad h = ut - \frac{1}{2}gt^2$$
Thrown UP at u: gravity takes away 10 m/s every second.
- $u$: launch speed upwards (m/s)
- $v$: velocity, up = + (m/s)
- $h$: height above the launch point (m)

**When:** Anything thrown straight up.
:::
:::formula
$$v^2 = u^2 - 2gh$$
Thrown up: speed at a height, no time needed.
- $u$: launch speed (m/s)
- $h$: height (m)

**When:** Thrown up; speed ↔ height.
:::
:::formula
$$t_{up} = \frac{u}{g},\quad H = \frac{u^2}{2g}$$
At the top v = 0, so u = gt and u² = 2gH.
- $t_{up}$: time to the top (s)
- $H$: maximum height (m)

**When:** Highest point / time to the top.
:::

## Worked example
:::example A ball is thrown vertically upward at 30 m/s. Taking g = 10 m/s², find the time to the top and the maximum height.
---
1. At the top v = 0. Up is positive, so a = −10 m/s².
2. v = u − gt → 0 = 30 − 10t → t = 3 s.
3. v² = u² − 2gH → 0 = 900 − 20H → H = 45 m.
4. Check: average speed going up = (30 + 0)/2 = 15 m/s, × 3 s = 45 m ✓.

**Answer:** 3 s, 45 m
:::

## Common mistakes
:::mistake
- Forgetting the ½ in h = ½gt² (gives double the height).
- Thinking acceleration is zero at the top — only the velocity is zero.
- Using +g on the way up (it must slow the object down).
- Thinking heavy objects fall faster (not without air resistance).
- Giving the time to the top when the question asks for the total time in the air (×2).
:::

## No-calculator tricks
:::tip
- ½gt² with g = 10 is just 5t²: 3 s → 45 m, 4 s → 80 m.
- H = u²/20: 20 m/s → 20 m, 30 m/s → 45 m, 40 m/s → 80 m.
- Landing speed from h: v = √(20h): 20 m → 20 m/s, 45 m → 30 m/s, 80 m → 40 m/s.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 3);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "Strobe every 0.5 s. After {t} s it has fallen {h} m and moves at {v} m/s."}$j$::jsonb) where id = 'P1.3.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "From {h} m: lands after {t} s at {v} m/s."}$j$::jsonb) where id = 'P1.3.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "Thrown up at {u} m/s: {tup} s up to {H} m, the same time back down."}$j$::jsonb) where id = 'P1.3.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": "{h0}", "g": 10}, "caption": "Up {=u^2/20} m above the roof, back down past the roof at {u} m/s, then {h0} m more: lands at {v} m/s."}$j$::jsonb) where id = 'P1.3.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{H}", "g": 10}, "caption": "Ball A falling on its own. B starts below it at {u} m/s; both feel the same g, so the gap shrinks at a steady {u} m/s."}$j$::jsonb) where id = 'P1.3.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "Dropped from rest"}$j$::jsonb) where id = 'P1.3.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "Thrown up: slowing by 10 m/s every second"}$j$::jsonb) where id = 'P1.3.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "Speed falls as height grows"}$j$::jsonb) where id = 'P1.3.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "Up until the speed reaches 0"}$j$::jsonb) where id = 'P1.3.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": "{H}", "g": 10}, "caption": "Up from the top, then down past the start"}$j$::jsonb) where id = 'P1.3.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "Dropped from rest"}$j$::jsonb) where id = 'P1.3.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "It passes the same height twice"}$j$::jsonb) where id = 'P1.3.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": 5, "g": 10}, "caption": "The ruler falls from rest until you catch it"}$j$::jsonb) where id = 'P1.3.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "Same g for every mass"}$j$::jsonb) where id = 'P1.3.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": 150, "g": 10}, "caption": "The gap grows with time"}$j$::jsonb) where id = 'P1.3.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "Up past P, top, down past P"}$j$::jsonb) where id = 'P1.3.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{=5*T^2}", "g": 10}, "caption": "The last second covers the most ground"}$j$::jsonb) where id = 'P1.3.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{ub}", "h0": "{H}", "g": 10}, "caption": "Released, it first keeps the balloon’s velocity"}$j$::jsonb) where id = 'P1.3.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": 20, "g": 10}, "caption": "Any mass: 20 m takes 2 s and lands at 20 m/s."}$j$::jsonb) where id = 'P1.3.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "At the top (t = 2 s) the arrow v disappears, but the ball keeps changing velocity."}$j$::jsonb) where id = 'P1.3.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 30, "h0": 0, "g": 10}, "caption": "The speed drops by 10 m/s every second on the way up and grows by 10 m/s every second on the way down."}$j$::jsonb) where id = 'P1.3.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 20, "a": -10, "t_end": 4}, "caption": "v = 20 − 10t: +20 m/s at the start, 0 at t = 2 s, −20 m/s at t = 4 s."}$j$::jsonb) where id = 'P1.3.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "2 s up, 2 s down: the strobe pattern is symmetric."}$j$::jsonb) where id = 'P1.3.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": 80, "g": 10}, "caption": "80 m (4 × 20 m) gives 40 m/s (2 × 20 m/s)."}$j$::jsonb) where id = 'P1.3.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 15, "h0": 0, "g": 10}, "caption": "Leaves at 15 m/s up, returns at 15 m/s down after 3 s."}$j$::jsonb) where id = 'P1.3.q007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": -5, "h0": 80, "g": 10}, "caption": "Thrown down at 5 m/s (v₀ = −5): same g, just a head start in speed."}$j$::jsonb) where id = 'P1.3.q008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": 80, "g": 10}, "caption": "From 80 m: 4 s to land, 40 m/s at the ground."}$j$::jsonb) where id = 'P1.3.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 20, "h0": 0, "g": 10}, "caption": "Thrown up at 20 m/s: 2 s to 20 m, 2 s back."}$j$::jsonb) where id = 'P1.3.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "Going up it slows: at {h} m it moves at {v} m/s."}$j$::jsonb) where id = 'P1.3.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{H}", "g": 10}, "caption": "After {t} s it has fallen {d} m, so it is {left} m above the ground."}$j$::jsonb) where id = 'P1.3.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "Falling {h} m takes {t} s and ends at {vv} m/s."}$j$::jsonb) where id = 'P1.3.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": "{u}", "h0": 0, "g": 10}, "caption": "Up for {tu} s to {H} m, then the same time back down."}$j$::jsonb) where id = 'P1.3.t022';
update topic_notes set body = $j$## Quick summary
- An x–t graph shows WHERE the object is; its slope (steepness) is the VELOCITY.
- A v–t graph shows HOW FAST (and which way) it moves; its slope is the ACCELERATION.
- The AREA between a v–t line and the time axis is the DISPLACEMENT (area below the axis counts as negative).
- Straight lines mean constant rates: a straight x–t line = constant velocity, a straight v–t line = constant acceleration.

::w[motion-graph] {"mode": "both", "u": 0, "a": 2, "t_end": 5} || Same motion twice: the x–t curve gets steeper (speeding up) while the v–t line is straight (constant acceleration).

## Key ideas
- Horizontal x–t line → at rest. Horizontal v–t line → constant velocity (not at rest!).
- A v–t line crossing the time axis → the object stops for an instant and turns around.
- Break odd shapes into triangles (½ × base × height) and rectangles (base × height).
- Distance = total area counting every part as positive; displacement = areas above minus areas below.

## See it move
::w[motion-graph] {"mode": "v-t", "u": 6, "a": -2, "t_end": 5, "highlight": "area"} || The v–t line crosses the axis at t = 3 s: the object turns round. Area above = forward, area below = backward.


## Formulas
:::formula
$$v = \text{slope of } x\text{–}t = \frac{\Delta x}{\Delta t}$$
Velocity from a position–time graph.
- $\Delta x$: change in position (m)
- $\Delta t$: time interval (s)

**When:** Reading speed/velocity off an x–t graph.
:::
:::formula
$$a = \text{slope of } v\text{–}t = \frac{\Delta v}{\Delta t}$$
Acceleration from a velocity–time graph.
- $\Delta v$: change in velocity (m/s)

**When:** Steepness of a v–t line.
:::
:::formula
$$s = \text{area under } v\text{–}t$$
Displacement = area between the v–t line and the time axis.
- $s$: displacement (m)

**When:** How far did it go?
:::
:::formula
$$\text{triangle} = \tfrac{1}{2}bh,\quad \text{trapezium} = \tfrac{(a+b)}{2}h$$
Areas you need for v–t graphs.
- $b, h$: base and height
- $a, b$: parallel sides of a trapezium

**When:** Splitting a v–t graph into simple shapes.
:::

## Worked example
:::example A v–t graph rises uniformly from 0 to 6 m/s in 3 s, then stays at 6 m/s for 2 s. Find the total displacement.
---
1. Split the area: a triangle (0–3 s) and a rectangle (3–5 s).
2. Triangle = ½ × 3 × 6 = 9 m.
3. Rectangle = 2 × 6 = 12 m.
4. Total = 9 + 12 = 21 m.

**Answer:** 21 m
:::

## Common mistakes
:::mistake
- Forgetting the ½ for triangle areas.
- Reading the slope when the area is asked (or the other way round).
- Thinking a horizontal v–t line means 'at rest'.
- Adding areas below the axis as positive when DISPLACEMENT is asked.
:::

## No-calculator tricks
:::tip
- Slope = rise ÷ run: read two clear grid points.
- Trapezium = average height × base: (2 + 8)/2 × 4 = 20.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 4);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{t}"}, "caption": "Slope {a} m/s²; shaded area {s} m."}$j$::jsonb) where id = 'P1.4.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{=V/t1}", "t_end": "{t1}"}, "caption": "The speeding-up triangle (area {tri} m); then a flat {V} m/s for {t2} s adds {rect} m."}$j$::jsonb) where id = 'P1.4.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": "{v}", "a": 0, "t_end": "{dt}"}, "caption": "Slope = Δx ÷ Δt between any two points of the line."}$j$::jsonb) where id = 'P1.4.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{=V/t1}", "t_end": "{t1}"}, "caption": "The first triangle of the trapezium. Total area over {T} s = {s} m."}$j$::jsonb) where id = 'P1.4.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-a}", "t_end": "{T}"}, "caption": "The line crosses zero at {tr} s and keeps going below."}$j$::jsonb) where id = 'P1.4.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": "{v}", "a": 0, "t_end": "{T}"}, "caption": "Slope of the x–t line = velocity"}$j$::jsonb) where id = 'P1.4.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=(v-u)/T}", "t_end": "{T}", "highlight": "area"}, "caption": "Shaded area = distance"}$j$::jsonb) where id = 'P1.4.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-2*u/T}", "t_end": "{T}", "highlight": "area"}, "caption": "Equal areas above and below the axis"}$j$::jsonb) where id = 'P1.4.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{a}", "t_end": "{T}", "highlight": "area"}, "caption": "Slope = acceleration, area = distance"}$j$::jsonb) where id = 'P1.4.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{va}", "a": "{=-a}", "t_end": "{dt}"}, "caption": "A falling v–t line: negative slope"}$j$::jsonb) where id = 'P1.4.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{=vk/3.6/t}", "t_end": "{t}"}, "caption": "Triangle area, with v in m/s"}$j$::jsonb) where id = 'P1.4.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 4, "a": 0, "t_end": 5}, "caption": "Up = moving away, flat = standing still, down = coming back"}$j$::jsonb) where id = 'P1.4.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 0, "a": 0, "t_end": 5}, "caption": "u = 0, a = 0: a flat x–t line."}$j$::jsonb) where id = 'P1.4.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "both", "u": 5, "a": 0, "t_end": 5}, "caption": "Flat v–t line (5 m/s) ↔ straight sloping x–t line."}$j$::jsonb) where id = 'P1.4.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 0, "a": 3, "t_end": 5}, "caption": "Getting steeper: speeding up."}$j$::jsonb) where id = 'P1.4.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "both", "u": 6, "a": -2, "t_end": 6}, "caption": "v = 0 at t = 3 s; the x–t curve turns back."}$j$::jsonb) where id = 'P1.4.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 2, "a": 1, "t_end": 5, "highlight": "area"}, "caption": "Shaded area = displacement."}$j$::jsonb) where id = 'P1.4.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": 6, "a": 0, "t_end": 5}, "caption": "A steep straight x–t line: fast and steady."}$j$::jsonb) where id = 'P1.4.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "both", "u": 2, "a": 2, "t_end": 5}, "caption": "x–t slope = v; v–t slope = a; v–t area = displacement."}$j$::jsonb) where id = 'P1.4.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 6, "a": -2, "t_end": 6, "highlight": "area"}, "caption": "+9 m then −9 m."}$j$::jsonb) where id = 'P1.4.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "a-t", "u": 0, "a": "{a1}", "t_end": "{t1}"}, "caption": "Area under a–t = change in speed: {a1} × {t1} = {v1} m/s."}$j$::jsonb) where id = 'P1.4.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "x-t", "u": "{v1}", "a": 0, "t_end": "{t1}"}, "caption": "Slope of the x–t line = speed: {x1} m in {t1} s."}$j$::jsonb) where id = 'P1.4.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{=Vv/t1}", "t_end": "{t1}", "highlight": "area"}, "caption": "Up to {Vv} m/s in {t1} s (a triangle), then a rectangle for {t2} s."}$j$::jsonb) where id = 'P1.4.t015';
update topic_notes set body = $j$## Quick summary
- A projectile moves sideways and falls at the same time. Treat the two directions SEPARATELY; they share only the time t.
- Horizontally there is no force (no air resistance), so the horizontal velocity never changes: x = vₓt.
- Vertically it is free fall with g = 10 m/s²: from a horizontal launch, h = ½gt² and v_y = gt.
- The speed at any moment combines the two parts with Pythagoras: v = √(vₓ² + v_y²).

::w[projectile] {"v0": 8, "angle": 0, "h0": 5} || Thrown horizontally at 8 m/s from 5 m: it falls for 1 s (like a dropped ball) and lands 8 m away. vₓ (orange) never changes; v_y (green) grows.

## Key ideas
- Thrown horizontally or just dropped from the same height → they land at the SAME time.
- The fall time depends only on the height: t = √(2h/g) (5 m → 1 s, 20 m → 2 s, 45 m → 3 s, 80 m → 4 s).
- Angled launch: vₓ = v₀ cos θ, v_y = v₀ sin θ. At the top v_y = 0 but vₓ is still there.
- On level ground the range R = v₀² sin 2θ / g is biggest at 45°; 30° and 60° give the same range.

## See it move
::w[projectile] {"v0": 20, "angle": 45, "h0": 0} || Angled launch: drag θ. 45° gives the longest range; 30° and 60° land at the same spot.


## Formulas
:::formula
$$t = \sqrt{\frac{2h}{g}}$$
Fall time of a horizontally launched object (or a dropped one) from height h.
- $h$: launch height (m)
- $t$: time in the air (s)

**When:** Horizontal launches: always find t first.
:::
:::formula
$$x = v_0 t$$
Horizontal distance = horizontal speed × time.
- $x$: horizontal distance / range (m)
- $v_0$: horizontal launch speed (m/s)

**When:** How far from the launch point does it land?
:::
:::formula
$$v = \sqrt{v_x^2 + v_y^2},\quad v_y = gt$$
Speed at a moment: combine the horizontal and vertical parts.
- $v_x$: horizontal velocity (m/s)
- $v_y$: vertical velocity (m/s)

**When:** Impact speed, speed after t seconds.
:::
:::formula
$$v_x = v_0\cos\theta,\quad v_y = v_0\sin\theta$$
Splitting an angled launch speed into parts.
- $\theta$: launch angle above the horizontal

**When:** Any launch at an angle.
:::
:::formula
$$T = \frac{2v_0\sin\theta}{g},\; H = \frac{(v_0\sin\theta)^2}{2g},\; R = \frac{v_0^2\sin 2\theta}{g}$$
Flight time, maximum height and range for a launch on level ground.
- $T$: time of flight (s)
- $H$: maximum height (m)
- $R$: range (m)

**When:** Angled launch that lands at the same height.
:::

## Worked example
:::example A ball is thrown horizontally at 8 m/s from a height of 5 m (g = 10 m/s²). Find the time in the air, the horizontal distance and the impact speed.
---
1. Vertical: 5 = ½ × 10 × t² → t = 1 s.
2. Horizontal: x = 8 × 1 = 8 m.
3. At impact v_y = gt = 10 m/s, vₓ = 8 m/s.
4. v = √(8² + 10²) = √164 = 2√41 ≈ 12.8 m/s.

**Answer:** 1 s, 8 m, 2√41 m/s
:::

## Common mistakes
:::mistake
- Thinking a faster horizontal throw stays in the air longer (the time depends only on the height).
- Giving the height as the range.
- Adding vₓ + v_y instead of using Pythagoras for the speed.
- Saying the velocity is zero at the top of an angled launch (only v_y is).
:::

## No-calculator tricks
:::tip
- Heights 5, 20, 45, 80 m → 1, 2, 3, 4 s of falling.
- sin 30° = ½, cos 30° = √3/2; sin 60° = √3/2, cos 60° = ½.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 5);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": "{h}"}, "caption": "Falls {h} m in {t} s while moving {v0} m/s sideways → lands {x} m away."}$j$::jsonb) where id = 'P1.5.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": "{h}"}, "caption": "At the ground: vₓ = {v0} m/s, v_y = {vy} m/s → v = {v} m/s."}$j$::jsonb) where id = 'P1.5.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": "{th}", "h0": 0}, "caption": "At {th}°: vₓ = v₀ cos θ stays the same all the way; v_y is zero only at the top."}$j$::jsonb) where id = 'P1.5.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{ve}", "angle": 0, "h0": "{h}"}, "caption": "Leaves the edge at {ve} m/s, falls {h} m in {t} s, lands {x} m out."}$j$::jsonb) where id = 'P1.5.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": 80}, "caption": "Horizontal throw: v_x stays, v_y grows by 10 m/s each second"}$j$::jsonb) where id = 'P1.5.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": "{th}", "h0": 0}, "caption": "The launch velocity and its two components"}$j$::jsonb) where id = 'P1.5.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": "{th}", "h0": 0}, "caption": "Up-and-down flight; range = v_x × T"}$j$::jsonb) where id = 'P1.5.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": "{h}"}, "caption": "Sideways speed changes where it lands, not when"}$j$::jsonb) where id = 'P1.5.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 37, "h0": 0}, "caption": "37° and 53° land in the same place"}$j$::jsonb) where id = 'P1.5.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": 80}, "caption": "vₓ stays {v0} m/s while v_y = gt grows: the velocity turns downwards."}$j$::jsonb) where id = 'P1.5.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": "{h}"}, "caption": "Across: {x} m in {t} s → down: {h} m."}$j$::jsonb) where id = 'P1.5.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": 80}, "caption": "Across {x} m, down {h} m: the straight line is √(x² + h²)."}$j$::jsonb) where id = 'P1.5.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": "{th}", "h0": 0}, "caption": "Vertically it is a throw straight up at {u} m/s."}$j$::jsonb) where id = 'P1.5.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 0, "h0": 80}, "caption": "The parcel moves forward as fast as the plane while it falls."}$j$::jsonb) where id = 'P1.5.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": 40}, "caption": "Across {d} m in {t} s → down {h} m."}$j$::jsonb) where id = 'P1.5.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{vk}", "angle": 0, "h0": "{hk}"}, "caption": "From {hk} m it falls for {tk} s; from {hl} m only {tl} s."}$j$::jsonb) where id = 'P1.5.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": "{h}"}, "caption": "It lands where drop ÷ across = tan {th}°."}$j$::jsonb) where id = 'P1.5.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": "{th}", "h0": "{H}"}, "caption": "Up first, then down past the cliff top to the sea {H} m below."}$j$::jsonb) where id = 'P1.5.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v}", "angle": 0, "h0": "{H}"}, "caption": "At {d} m across it must still be above {hw} m."}$j$::jsonb) where id = 'P1.5.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 10, "angle": 0, "h0": 20}, "caption": "The strobe images line up in height with a dropped ball: 2 s to fall 20 m."}$j$::jsonb) where id = 'P1.5.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 45, "h0": 0}, "caption": "At the top only the orange vₓ arrow is left."}$j$::jsonb) where id = 'P1.5.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 15, "angle": 30, "h0": 0}, "caption": "The orange vₓ arrow keeps the same length."}$j$::jsonb) where id = 'P1.5.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 45, "h0": 0}, "caption": "Try 30°, 45°, 60° with the slider."}$j$::jsonb) where id = 'P1.5.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 60, "h0": 0}, "caption": "Compare with 30°: same landing spot, higher arc."}$j$::jsonb) where id = 'P1.5.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 37, "h0": 0}, "caption": "A parabola."}$j$::jsonb) where id = 'P1.5.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 10, "angle": 0, "h0": 20}, "caption": "10 m/s horizontal from 20 m."}$j$::jsonb) where id = 'P1.5.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 30, "h0": 0}, "caption": "20 m/s at 30°."}$j$::jsonb) where id = 'P1.5.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{vx}", "angle": 0, "h0": 45}, "caption": "Sideways {vx} m/s stays; the downward speed grows by 10 m/s every second."}$j$::jsonb) where id = 'P1.5.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": "{h}"}, "caption": "{v0} m/s sideways and {vy} m/s down at the end."}$j$::jsonb) where id = 'P1.5.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{v0}", "angle": 0, "h0": "{h}"}, "caption": "Falls {h} m in {t} s while moving {v0} m/s sideways → lands {x} m away."}$j$::jsonb) where id = 'P1.5.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": "{vB}", "angle": 0, "h0": "{h}"}, "caption": "Leaves the edge at {vB} m/s and falls {h} m in {t} s."}$j$::jsonb) where id = 'P1.5.t023';
update topic_notes set body = $j$## Quick summary
- A force is a push or pull (unit: newton, N). It is a vector: size + direction.
- Weight W = mg pulls down; a surface pushes back with a normal force N, perpendicular to the surface.
- A spring pulls back with F = kx, where x is the EXTENSION (stretched length − natural length), in metres.
- Friction opposes sliding. While an object stays still, static friction just matches the push (up to a maximum μN). Once it slides, friction = μN.
- Forces add like arrows: two forces F₁ and F₂ give a resultant between |F₁ − F₂| and F₁ + F₂; at 90° it is √(F₁² + F₂²).

::w[force-diagram] {"scene": "box-pull", "show": "forces", "m": 5, "mu": 0.5, "F": 20, "angle": 0} || A 20 N pull on a 5 kg box (μ = 0.5, max friction 25 N): it does NOT move, and static friction is exactly 20 N. Drag F above 25 N and it starts sliding.

## Key ideas
- Equilibrium = net force zero → the object is at rest OR moving at constant velocity.
- Static friction is NOT always μN: a 5 N push on a box that doesn't move meets exactly 5 N of friction.
- Convert cm → m before using k (N/m): 4 cm = 0.04 m.
- Resolve a slanted force into components: F cos θ (along) and F sin θ (across).
- Will it move? Compare the push with the most static friction μₛ N. Below it: no motion and friction = the push. Above it: it slides and friction = μₖ N.

## See it move
::w[vector-2d] {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"} || 3 N + 4 N at right angles: resultant 5 N (between 1 N and 7 N).


## Formulas
:::formula
$$W = mg$$
Weight = mass × gravitational field strength (g = 10 N/kg on Earth).
- $W$: weight (N)
- $m$: mass (kg)
- $g$: 10 N/kg

**When:** Any weight / gravity force.
:::
:::formula
$$F = kx$$
Hooke's law: spring force ∝ extension (within the elastic limit).
- $k$: spring constant (N/m)
- $x$: extension = L − L₀ (m)

**When:** Springs, elastic bands, spring balances.
:::
:::formula
$$f_k = \mu_k N$$
Kinetic (sliding) friction: once the object SLIDES, friction has one fixed size μₖN — however hard you push and however fast it goes. When only one μ is given, use it. Your tutor writes R for N.
- $f_k$: kinetic (sliding) friction (N)
- $\mu_k$: coefficient of kinetic friction (no unit)
- $N$: normal force (N); N = mg on a flat floor
- $\mu$: the coefficient when only one is given

**When:** The object is sliding: 'slides', 'moves along', 'at constant speed', or the push is bigger than the most static friction μₛN (card F8).
:::
:::formula
$$f_s = F_{push}\ \text{(at rest)},\qquad f_{s,\max} = \mu_s N$$
Static friction: while the object stays still, friction exactly matches the push — up to a maximum μₛN. Push smaller than μₛN → it stays still and friction = the push. Push bigger → it slides and kinetic friction μₖN (F3) takes over.
- $f_s$: static friction (N) — equal to the push while at rest
- $F_{push}$: the applied push or pull (N)
- $\mu_s$: coefficient of static friction (no unit)
- $f_{s,\max}$: the most static friction the surface can give (N)
- $N$: normal force (N); N = mg on a flat floor

**When:** 'rests', 'does not move', 'will it move?', 'smallest force to start it moving', a push AND μₛ are given: first compare the push with μₛN.
:::
:::formula
$$|F_1 - F_2| \le R \le F_1 + F_2$$
Range of the resultant of two forces (opposite → smallest, same direction → largest).
- $R$: resultant (N)

**When:** 'Which value can the resultant NOT be?'
:::
:::formula
$$R = \sqrt{F_1^2 + F_2^2}\quad (90^\circ)$$
Resultant of two perpendicular forces (Pythagoras).
- $F_1, F_2$: perpendicular forces (N)

**When:** Forces at right angles; 3-4-5 triangles.
:::
:::formula
$$T\cos\theta = mg,\quad T\sin\theta = F \;\Rightarrow\; F = mg\tan\theta$$
A ball on a rope held aside by a sideways force F: the rope’s pull T has an upward part that holds the weight and a sideways part that balances F.
- $T$: tension: the pull of the rope (N)
- $F$: sideways (horizontal) force (N)
- $\theta$: angle of the rope from the VERTICAL
- $mg$: weight (N)

**When:** Three forces in balance, one of them along a slanted rope or string.
:::
:::formula
$$F\cos\theta,\; F\sin\theta;\qquad \text{slope: } mg\sin\theta,\; N = mg\cos\theta$$
Split a slanted force into two parts at right angles: next to the angle → cos, opposite → sin. On a slope the weight splits into mg sin θ (down the slope) and mg cos θ (into it, balanced by the normal force N).
- $F$: force (N)
- $\theta$: angle (to the horizontal, or the slope angle)
- $N$: normal force (N)
- $m$: mass (kg)

**When:** Ropes pulling at an angle, blocks on slopes. A rope pulling upward also lifts: N = mg − F sin θ.
:::

## Worked example
:::example A spring (k = 200 N/m) has a natural length of 10 cm and is stretched to 14 cm. What force is needed?
---
1. Extension x = 14 − 10 = 4 cm = 0.04 m.
2. F = kx = 200 × 0.04.
3. F = 8 N.

**Answer:** 8 N
:::

## Common mistakes
:::mistake
- Using the total length instead of the extension in F = kx.
- Forgetting cm → m (getting 100× too big).
- Using μN for an object that is NOT moving (static friction just balances the push).
- Adding perpendicular forces directly (3 + 4 = 7 instead of 5).
:::

## No-calculator tricks
:::tip
- kx with x in cm: k × x ÷ 100 (200 × 4 ÷ 100 = 8).
- tan 30° = √3/3, tan 45° = 1, tan 60° = √3.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 6);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{xm}", "k": "{k}", "m": 1}, "caption": "A spring stretched by x = {xm} m pulls back with F = kx = {F} N."}$j$::jsonb) where id = 'P1.6.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mu}", "F": "{P}", "angle": 0}, "caption": "Push {P} N; maximum friction μmg = {fmax} N."}$j$::jsonb) where id = 'P1.6.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 4, "ay": 0, "bx": -2, "by": 0, "op": "add"}, "caption": "Opposite gives the smallest, {mn} N; same direction the largest, {mx} N."}$j$::jsonb) where id = 'P1.6.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "Scaled: {F1} N and {F2} N at 90° give {R} N."}$j$::jsonb) where id = 'P1.6.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{th}", "hyp": 5, "show": "ratios"}, "caption": "Force triangle: the weight {W} N is the long side; the two shorter sides are mg cos θ and mg sin θ."}$j$::jsonb) where id = 'P1.6.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": 0, "F": 0, "angle": 0}, "caption": "Weight mg down, normal force up"}$j$::jsonb) where id = 'P1.6.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mu}", "F": "{=f+5}", "angle": 0}, "caption": "Friction opposes the sliding"}$j$::jsonb) where id = 'P1.6.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 4, "ay": 0, "bx": "{=4*F2/F1}", "by": 0, "op": "add"}, "caption": "Forces along one line"}$j$::jsonb) where id = 'P1.6.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": "{=a/2}", "ay": 0, "bx": 0, "by": "{=b/2}", "op": "add"}, "caption": "Right angle → Pythagoras"}$j$::jsonb) where id = 'P1.6.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mu}", "F": "{P}", "angle": 0}, "caption": "Balanced forces: no acceleration"}$j$::jsonb) where id = 'P1.6.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 0, "ay": "{=-m}", "bx": 0, "by": "{m}", "op": "add"}, "caption": "Friction up balances the weight down"}$j$::jsonb) where id = 'P1.6.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{=90-th}", "hyp": 5, "show": "ratios"}, "caption": "The force triangle: mg, F and T"}$j$::jsonb) where id = 'P1.6.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mus}", "F": "{F}", "angle": 0}, "caption": "Push vs the most static friction μₛ N = {fs} N."}$j$::jsonb) where id = 'P1.6.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": "{m}", "angle": "{th}", "mu": 0}, "caption": "mg sin θ along the slope, mg cos θ into it."}$j$::jsonb) where id = 'P1.6.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "hanging", "show": "forces", "m": "{m}", "a": 0}, "caption": "At rest: kx = mg = {W} N."}$j$::jsonb) where id = 'P1.6.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "hanging", "show": "forces", "m": 1, "a": 0}, "caption": "Extra {dF} N → extra {=L2-L1} cm."}$j$::jsonb) where id = 'P1.6.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "book-on-table", "show": "forces", "m": "{m}"}, "caption": "Weight = mg: the same mass, a smaller g on the Moon."}$j$::jsonb) where id = 'P1.6.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "hanging", "show": "forces", "m": 2, "a": 0}, "caption": "Side by side: share the load. End to end: each takes all of it."}$j$::jsonb) where id = 'P1.6.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": "{m}", "angle": "{th}", "mu": "{mu}"}, "caption": "At rest: friction = mg sin θ, N = mg cos θ."}$j$::jsonb) where id = 'P1.6.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": "{m}", "angle": "{th}", "mu": "{mu}"}, "caption": "Stays if μmg cos θ ≥ mg sin θ, that is μ ≥ tan θ."}$j$::jsonb) where id = 'P1.6.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "book-on-table", "m": 2}, "caption": "Weight W = mg points down."}$j$::jsonb) where id = 'P1.6.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "m": 6, "mu": 0.5, "F": 10, "angle": 0}, "caption": "Push 10 N, friction 10 N: still at rest."}$j$::jsonb) where id = 'P1.6.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "m": 2, "mu": 0.3, "F": 20, "angle": 0}, "caption": "f (magenta) points against the motion."}$j$::jsonb) where id = 'P1.6.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "function-plotter", "params": {"fn": "a*x", "a": 2, "xmin": 0, "xmax": 6, "ymin": 0, "ymax": 12}, "caption": "F = kx: a straight line through the origin."}$j$::jsonb) where id = 'P1.6.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "book-on-table", "m": 3, "show": "resultant"}, "caption": "W and N cancel: net force 0."}$j$::jsonb) where id = 'P1.6.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "m": 2, "angle": 30, "mu": 0.8, "show": "components"}, "caption": "N balances mg cos θ only."}$j$::jsonb) where id = 'P1.6.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "3 N ⊥ 4 N → 5 N."}$j$::jsonb) where id = 'P1.6.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "m": 5, "mu": 0.4, "F": 15, "angle": 0}, "caption": "15 N push → 15 N static friction."}$j$::jsonb) where id = 'P1.6.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": "{m}", "mu": 0.75, "F": "{F}", "angle": 53}, "caption": "F cos 53° pulls along; F sin 53° lifts and makes N smaller."}$j$::jsonb) where id = 'P1.6.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{th}", "hyp": 5, "show": "ratios"}, "caption": "Force triangle: the weight, the push and N. N is the longest side."}$j$::jsonb) where id = 'P1.6.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": 37, "hyp": 5, "show": "ratios"}, "caption": "The weight is the hypotenuse; the two tensions are the legs (3-4-5)."}$j$::jsonb) where id = 'P1.6.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{x}", "k": "{k}", "m": 1}, "caption": "Stretched by {x} m, the spring pulls back with F = kx = {F} N."}$j$::jsonb) where id = 'P1.6.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "shm", "params": {"system": "spring", "A": "{=dx/100}", "k": "{k}", "m": 1}, "caption": "Stretched by {dx} cm = {=dx/100} m: F = kx = {F} N."}$j$::jsonb) where id = 'P1.6.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mu}", "F": "{P}", "angle": 0}, "caption": "Pull {P} N; friction can give up to {fmax} N, so it stays at rest."}$j$::jsonb) where id = 'P1.6.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": "{a}", "ay": 0, "bx": "{b}", "by": 0, "op": "add"}, "caption": "All in the same direction gives the largest resultant."}$j$::jsonb) where id = 'P1.6.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "right-triangle", "params": {"angle": "{th}", "hyp": 5, "show": "ratios"}, "caption": "Force triangle: weight {=10*m} N, the horizontal force and the tension."}$j$::jsonb) where id = 'P1.6.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mus}", "F": "{F}", "angle": 0}, "caption": "Push {F} N; the floor can grip with at most μₛmg = {fs} N."}$j$::jsonb) where id = 'P1.6.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "mu": "{mus}", "F": "{F}", "angle": 0}, "caption": "Push {F} N; the floor can grip with at most μₛmg = {fs} N."}$j$::jsonb) where id = 'P1.6.t030';
update topic_notes set body = $j$## Quick summary
- 1st law: with no net force, an object stays at rest or keeps moving in a straight line at constant speed (inertia).
- 2nd law: the net force causes acceleration, F_net = ma. Same force on twice the mass → half the acceleration.
- 3rd law: forces come in pairs — A pushes B, B pushes A back equally hard in the opposite direction, on a DIFFERENT object.
- Method: draw the forces on ONE object, find the net force along the motion, then a = F_net/m.

::w[force-diagram] {"scene": "incline", "show": "components", "m": 2, "angle": 30, "mu": 0} || Smooth 30° slope: the along-slope part of the weight, mg sin 30° = mg/2, gives a = 5 m/s² for any mass.

## Key ideas
- Smooth incline: a = g sin θ (mass cancels). At 30°, a = 5 m/s².
- Pulled with friction: a = (F − μmg)/m.
- Blocks pushed together: they share one acceleration a = F/(m₁ + m₂).
- Lift: the scale reads N = m(g + a) — more when accelerating up, less when accelerating down.
- Your tutor writes R for the normal (reaction) force N. Lift: R = m(g ± a); steady speed → R = mg; free fall → R = 0 (weightless). The direction of the ACCELERATION decides + or −, not the direction of motion.

## See it move
::w[force-diagram] {"scene": "lift", "m": 50, "a": 2} || Lift accelerating up at 2 m/s²: N = m(g + a) = 600 N for a 50 kg person — they feel heavier.


## Formulas
:::formula
$$F_{net} = ma$$
Net force = mass × acceleration (in the direction of the net force).
- $F_{net}$: net (resultant) force (N)
- $m$: mass (kg)
- $a$: acceleration (m/s²)

**When:** Every dynamics problem.
:::
:::formula
$$a = g\sin\theta$$
Acceleration down a smooth (frictionless) incline.
- $\theta$: angle of the slope

**When:** Smooth slopes, 'released from rest on a smooth incline'.
:::
:::formula
$$a = \frac{F - \mu mg}{m}$$
Horizontal pull F against sliding friction μmg.
- $\mu$: coefficient of friction

**When:** Pulled/pushed blocks on rough floors.
:::
:::formula
$$a = \frac{F}{m_1 + m_2}$$
Two blocks moving together share one acceleration.
- $m_1, m_2$: the two masses (kg)

**When:** Connected or touching bodies.
:::
:::formula
$$N = m(g \pm a)$$
Normal force (scale reading) in a lift: + when the acceleration points UP, − when it points DOWN. Constant velocity → N = mg; free fall (a = g down) → N = 0. Your tutor writes R (reaction force).
- $N$: normal force / scale reading (N)

**When:** Lifts, 'apparent weight'.
:::

## Worked example
:::example A 5 kg block is released from rest on a smooth 30° incline (g = 10 m/s²). How far does it slide in 2 s?
---
1. Along the slope the net force is mg sin 30° = 5 × 10 × ½ = 25 N.
2. a = 25 / 5 = 5 m/s² (= g sin 30°; the mass cancels).
3. s = ½at² = ½ × 5 × 2² = 10 m.

**Answer:** 10 m
:::

## Common mistakes
:::mistake
- Using g instead of g sin θ on an incline.
- Forgetting the ½ in s = ½at² (20 m instead of 10 m).
- Forgetting friction (or adding it instead of subtracting).
- Thinking action–reaction forces cancel — they act on DIFFERENT objects.
:::

## No-calculator tricks
:::tip
- sin 30° = ½: g sin 30° = 5 m/s².
- μmg with μ = 0.2, m = 5: 0.2 × 50 = 10 N.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 7);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "two-blocks", "m": "{m}", "m2": 0.5, "F": "{F}"}, "caption": "Net force {F} N on {m} kg → a = {a} m/s²."}$j$::jsonb) where id = 'P1.7.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{t}", "highlight": "area"}, "caption": "Area under the line = {s} m; slope = a = {a} m/s²."}$j$::jsonb) where id = 'P1.7.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": "{m}", "angle": 30, "mu": 0}, "caption": "mg sin 30° along the slope; mg cos 30° is cancelled by N."}$j$::jsonb) where id = 'P1.7.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": "{m}", "mu": "{mu}", "F": "{F}", "angle": 0}, "caption": "Net force = {F} − {f} = {=F-f} N."}$j$::jsonb) where id = 'P1.7.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "two-blocks", "m": "{m1}", "m2": "{m2}", "F": "{F}"}, "caption": "a = {a} m/s² for both; B needs only m₂a = {P} N."}$j$::jsonb) where id = 'P1.7.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": "{m}", "angle": "{th}", "mu": 0}, "caption": "Weight split along and into the slope"}$j$::jsonb) where id = 'P1.7.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": "{m}", "mu": "{mu}", "F": "{F}", "angle": 0}, "caption": "Pull minus friction = net force"}$j$::jsonb) where id = 'P1.7.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "two-blocks", "m": "{m1}", "m2": "{m2}", "F": "{F}"}, "caption": "One push, both blocks"}$j$::jsonb) where id = 'P1.7.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": 4}, "caption": "The lift speeds up"}$j$::jsonb) where id = 'P1.7.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 5, "mu": 0.2, "F": 10, "angle": 0}, "caption": "Balanced: forward = backward"}$j$::jsonb) where id = 'P1.7.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{v}", "a": "{=-a}", "t_end": 2}, "caption": "Speed falling: acceleration opposite to the motion"}$j$::jsonb) where id = 'P1.7.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "lift", "show": "forces", "m": "{m}", "a": "{a}"}, "caption": "N − mg = ma: the difference from the weight gives the acceleration."}$j$::jsonb) where id = 'P1.7.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 0, "a": "{a}", "t_end": "{t}"}, "caption": "Slope of the v–t line = a = F ÷ m."}$j$::jsonb) where id = 'P1.7.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": "{m}", "angle": "{th}", "mu": "{mu}"}, "caption": "Down the slope mg sin θ; friction μmg cos θ against the motion."}$j$::jsonb) where id = 'P1.7.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "pulley", "show": "forces", "m": "{m1}", "m2": "{m2}"}, "caption": "The hanging weight {=m2*g} N drives both blocks."}$j$::jsonb) where id = 'P1.7.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "pulley", "show": "forces", "m": "{m1}", "m2": "{m2}"}, "caption": "Heavier side goes down; the tension lies between the two weights."}$j$::jsonb) where id = 'P1.7.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "components", "m": "{m}", "mu": "{mu}", "F": "{F}", "angle": "{th}"}, "caption": "Along {Fx} N, up {Fy} N: N = mg − F sin θ = {N} N."}$j$::jsonb) where id = 'P1.7.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-a}", "t_end": "{=u/a}"}, "caption": "Area under the line = stopping distance {s} m."}$j$::jsonb) where id = 'P1.7.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "two-blocks", "show": "forces", "m": "{m1}", "m2": "{m2}", "F": "{F}"}, "caption": "The string pulls only the rear block."}$j$::jsonb) where id = 'P1.7.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "lift", "show": "forces", "m": "{Mt}", "a": "{a}"}, "caption": "Cable tension on lift + passenger: T = (M + m)(g + a)."}$j$::jsonb) where id = 'P1.7.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 5, "a": 0, "t_end": 6}, "caption": "No net force: v stays at 5 m/s."}$j$::jsonb) where id = 'P1.7.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "book-on-table", "show": "pairs", "m": 2}, "caption": "Same-colour arrows are action–reaction pairs."}$j$::jsonb) where id = 'P1.7.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "lift", "m": 60, "a": 2}, "caption": "N = 60 × (10 + 2) = 720 N > 600 N."}$j$::jsonb) where id = 'P1.7.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "two-blocks", "m": 2, "m2": 2, "F": 20}, "caption": "Twice the mass to push → half the acceleration."}$j$::jsonb) where id = 'P1.7.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "m": 10, "angle": 30, "mu": 0}, "caption": "a = g sin 30° = 5 m/s² for any mass."}$j$::jsonb) where id = 'P1.7.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "m": 5, "mu": 0.4, "F": 20, "angle": 0, "show": "resultant"}, "caption": "Balanced forces: the box keeps its velocity."}$j$::jsonb) where id = 'P1.7.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "book-on-table", "show": "pairs", "m": 2}, "caption": "Pairs act on different objects."}$j$::jsonb) where id = 'P1.7.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": 4, "mu": 0.25, "F": 30, "angle": 0}, "caption": "30 N − 10 N = 20 N net → 5 m/s²."}$j$::jsonb) where id = 'P1.7.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": "{m}", "mu": "{mu}", "F": "{F}", "angle": 0}, "caption": "Net force = {F} − {f} = {=F-f} N."}$j$::jsonb) where id = 'P1.7.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": "{m}", "mu": 0, "F": "{F}", "angle": 0}, "caption": "{F} N on {m} kg gives a = {a} m/s²."}$j$::jsonb) where id = 'P1.7.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "components", "m": "{m}", "angle": 30, "mu": 0}, "caption": "Along the slope only mg sin 30° acts: a = 5 m/s²."}$j$::jsonb) where id = 'P1.7.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": "{F1}", "ay": 0, "bx": "{F2}", "by": 0, "op": "add"}, "caption": "Same direction: {=F1+F2} N; opposite: {=F2-F1} N."}$j$::jsonb) where id = 'P1.7.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "resultant", "m": "{m}", "mu": "{mu}", "F": "{F}", "angle": 0}, "caption": "Net force = {F} − {f} = {=F-f} N."}$j$::jsonb) where id = 'P1.7.t025';
update topic_notes set body = $j$## Quick summary
- Momentum p = mv measures 'how much motion' an object carries. It is a VECTOR: direction matters.
- A force acting for a time gives an impulse J = F·t (unit N·s = kg·m/s).
- Impulse changes momentum: F·t = mv − mu = Δp. This is just F = ma rewritten, because a = (v − u)/t.
- For a changing force, the impulse is the AREA under the force–time graph.

::w[force-time] {"shape": "constant", "F": 10, "t": 2, "m": 2, "u": 0} || Impulse = area under the F–t graph = 10 × 2 = 20 N·s. It gives the 2 kg mass Δv = 20/2 = 10 m/s.

## Key ideas
- Same Δp in a longer time → smaller force (airbags, bending your knees when landing, catching an egg gently).
- When something bounces back, the momentum changes by m(u + v) — the direction flips, so the changes ADD.
- Momentum and kinetic energy are different: p = mv (vector), KE = ½mv² (scalar). KE = p²/(2m).
- Take one direction as positive and give every velocity in the other direction a minus sign.

## See it move
::w[force-time] {"shape": "triangle", "F": 20, "t": 2, "m": 2, "u": 0} || A changing force: the area of the triangle is ½ × 20 × 2 = 20 N·s — the same impulse as the rectangle above.


## Formulas
:::formula
$$p = mv$$
Momentum = mass × velocity, in the direction of motion.
- $p$: momentum (kg·m/s)
- $m$: mass (kg)
- $v$: velocity (m/s)

**When:** Any 'how much momentum' question.
:::
:::formula
$$J = F t$$
Impulse = force × the time it acts.
- $J$: impulse (N·s)
- $F$: force (N)
- $t$: time (s)

**When:** A constant force acting for a known time.
:::
:::formula
$$F t = mv - mu = \Delta p$$
Impulse–momentum theorem: the impulse of the net force equals the change in momentum.
- $u$: velocity before (m/s)
- $v$: velocity after (m/s)
- $\Delta p$: change in momentum (kg·m/s)

**When:** Linking forces, times and velocity changes (collisions, kicks, catches). If the object comes back (bounces), its v is NEGATIVE: hits a wall at 7 m/s, bounces at 2 m/s → u = +7, v = −2, Δp = m(−2 − 7).
:::
:::formula
$$F = \frac{\Delta p}{\Delta t}$$
Average force = change in momentum ÷ the time it takes.
- $\Delta t$: contact time (s)

**When:** Average force during an impact.
:::

## Worked example
:::example A 0.5 kg ball hits a wall at 8 m/s and bounces straight back at 6 m/s. Contact lasts 0.1 s. Find the change in momentum and the average force.
---
1. Take 'towards the wall' as positive: u = +8 m/s, v = −6 m/s.
2. Δp = mv − mu = 0.5 × (−6) − 0.5 × 8 = −3 − 4 = −7 kg·m/s (size 7).
3. F = Δp/Δt = 7 / 0.1 = 70 N, pointing away from the wall.

**Answer:** Δp = 7 kg·m/s, F = 70 N
:::

## Common mistakes
:::mistake
- Forgetting the direction change when something bounces back (using u − v instead of u + v).
- Mixing up momentum (mv) and kinetic energy (½mv²).
- Using the rectangle F·t when the F–t graph is a triangle (forgot ½).
- Giving the impulse (N·s) when the question asks for a speed (divide by m).
- Forgetting grams → kilograms.
:::

## No-calculator tricks
:::tip
- Units: N·s = kg·m/s, so impulse and momentum can be compared directly.
- Dividing by 0.1 s is ×10; by 0.2 s is ×5; by 0.5 s is ×2.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 8);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{v}", "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "The 'before' bar of the first cart is its momentum p = mv = {p} kg·m/s."}$j$::jsonb) where id = 'P1.8.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": "{m}", "u": 0}, "caption": "Rectangle area = {F} × {t} = {J} N·s = momentum gained."}$j$::jsonb) where id = 'P1.8.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-(u+w)}", "t_end": 1}, "caption": "Velocity (towards the wall = +) goes from +{u} to −{w} m/s: a change of {=u+w} m/s, not {=u-w}. (Contact time drawn as 1 s so you can see it.)"}$j$::jsonb) where id = 'P1.8.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "triangle", "F": "{F}", "t": "{t}", "m": "{m}", "u": 0}, "caption": "Triangle area = ½ × {F} × {t} = {J} N·s."}$j$::jsonb) where id = 'P1.8.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "It reaches the ground at √(2gh) = {v} m/s; the ground then removes {p} kg·m/s of momentum in {tc} s."}$j$::jsonb) where id = 'P1.8.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": 1, "u": 0}, "caption": "Impulse = area of the rectangle"}$j$::jsonb) where id = 'P1.8.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{dp}", "t": 1, "m": "{m}", "u": "{u}"}, "caption": "The impulse raises the momentum"}$j$::jsonb) where id = 'P1.8.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": "{m}", "u": 0}, "caption": "Same Δp: shorter time, bigger force"}$j$::jsonb) where id = 'P1.8.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": 10, "t": 1, "m": 1, "u": "{u}"}, "caption": "Impulse = area under F–t"}$j$::jsonb) where id = 'P1.8.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": 4, "t": "{k}", "m": 1, "u": 0}, "caption": "Same area, lower and longer"}$j$::jsonb) where id = 'P1.8.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{v}", "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Momentum bar = m × v"}$j$::jsonb) where id = 'P1.8.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": 1, "u": 0}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 3, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "p = mv with v in m/s"}$j$::jsonb) where id = 'P1.8.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": "{m}", "u": 0}, "caption": "Impulse F × t removes all the momentum mv"}$j$::jsonb) where id = 'P1.8.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "It lands at √(2gh), then the floor changes its momentum"}$j$::jsonb) where id = 'P1.8.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": -10, "t_end": "{=u/5}"}, "caption": "Velocity goes from +{u} to −{u} m/s"}$j$::jsonb) where id = 'P1.8.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": "{m}", "u": 0}, "caption": "Same Δp; the time sets the force"}$j$::jsonb) where id = 'P1.8.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{J}", "t": 1, "m": "{m}", "u": "{u}"}, "caption": "The impulse acts against the motion"}$j$::jsonb) where id = 'P1.8.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F1}", "t": "{t1}", "m": "{m}", "u": 0}, "caption": "Two rectangles: add their areas"}$j$::jsonb) where id = 'P1.8.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 3, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Same momentum bar, different masses"}$j$::jsonb) where id = 'P1.8.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": "{m}", "u": "{u}"}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{v}", "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "p = √(2mEₖ)"}$j$::jsonb) where id = 'P1.8.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{=tms/1000}", "m": "{=mg/1000}", "u": 0}, "caption": "A huge force for a very short time"}$j$::jsonb) where id = 'P1.8.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h1}", "g": 10}, "caption": "It lands at √(2gh), then the floor changes its momentum"}$j$::jsonb) where id = 'P1.8.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{J}", "t": 1, "m": "{m}", "u": 0}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": "{u}", "a": "{=-2*u}", "t_end": 1}, "caption": "+{u} to −{u} m/s"}$j$::jsonb) where id = 'P1.8.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 3, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Same momentum, different KE"}$j$::jsonb) where id = 'P1.8.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": 4, "t": 2, "m": 2, "u": 0}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{J}", "t": 1, "m": "{m}", "u": "{u}"}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": 1, "u": 0}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t030';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": "{m}", "u": "{u}"}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t031';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 3, "v1": 2, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "p = mv, m in kg"}$j$::jsonb) where id = 'P1.8.t032';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": "{m}", "u": "{u}"}, "caption": "The push is to the LEFT"}$j$::jsonb) where id = 'P1.8.t033';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{t}", "m": "{m}", "u": "{u}"}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t034';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": 10, "t": 1, "m": 1, "u": 0}, "caption": "Every second, ρAv kg of water loses v m/s"}$j$::jsonb) where id = 'P1.8.t035';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": 1, "m": 1, "u": 0}, "caption": "n bullets per second, each mv"}$j$::jsonb) where id = 'P1.8.t036';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": 1, "m": 1, "u": 0}, "caption": "Momentum given per second = rv"}$j$::jsonb) where id = 'P1.8.t037';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 4, "bx": 3, "by": -4, "op": "sub"}, "caption": "Along the wall: unchanged. Across: reversed."}$j$::jsonb) where id = 'P1.8.t038';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "trapezoid", "F": "{F}", "t": "{=2*t1+t2}", "m": "{m}", "u": "{u}"}, "caption": "Impulse = trapezium area"}$j$::jsonb) where id = 'P1.8.t039';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h1}", "g": 10}, "caption": "It lands at √(2gh), then the floor changes its momentum"}$j$::jsonb) where id = 'P1.8.t040';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "free-fall", "params": {"v0": 0, "h0": "{h}", "g": 10}, "caption": "It lands at √(2gh), then the floor changes its momentum"}$j$::jsonb) where id = 'P1.8.t041';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{=r*u}", "t": 1, "m": 1, "u": 0}, "caption": "Thrust = momentum given to the gas per second"}$j$::jsonb) where id = 'P1.8.t042';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{v}", "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "p and Eₖ together fix m and v"}$j$::jsonb) where id = 'P1.8.t043';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 3, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Same KE: the heavier one has more momentum"}$j$::jsonb) where id = 'P1.8.t044';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "box-pull", "show": "forces", "m": "{m}", "angle": 0, "mu": "{mu}", "F": "{F}"}, "caption": "Net force = F − μmg"}$j$::jsonb) where id = 'P1.8.t045';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": 1, "m": "{m}", "u": 0}, "caption": "Impulse = area under the F–t graph"}$j$::jsonb) where id = 'P1.8.t046';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u}", "m2": "{m2}", "v2": 0, "type": "inelastic"}, "caption": "A loses exactly the momentum B gains"}$j$::jsonb) where id = 'P1.8.t047';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{=m*v/t}", "t": "{t}", "m": "{m}", "u": "{v}"}, "caption": "A longer stop means a smaller force"}$j$::jsonb) where id = 'P1.8.t048';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": 6, "t": 2, "m": 3}, "caption": "6 N for 2 s = 12 N·s = 12 kg·m/s."}$j$::jsonb) where id = 'P1.8.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 3, "m2": 2, "v2": -3, "type": "elastic"}, "caption": "The two 'before' bars point opposite ways: total 0."}$j$::jsonb) where id = 'P1.8.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "triangle", "F": 20, "t": 4, "m": 2}, "caption": "Same area (impulse) spread over a longer time → lower peak force."}$j$::jsonb) where id = 'P1.8.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": 10, "t": 1, "m": 2, "u": 3}, "caption": "Before 6 kg·m/s, impulse 10 N·s, after 16 kg·m/s."}$j$::jsonb) where id = 'P1.8.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "trapezoid", "F": 20, "t": 2, "m": 2}, "caption": "The shaded area is the impulse."}$j$::jsonb) where id = 'P1.8.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 6, "m2": 3, "v2": -2, "type": "elastic"}, "caption": "Same size of momentum (6 kg·m/s); the 1 kg cart has 18 J, the 3 kg cart only 6 J."}$j$::jsonb) where id = 'P1.8.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "motion-graph", "params": {"mode": "v-t", "u": 5, "a": -9, "t_end": 1}, "caption": "Bouncing: velocity goes from +5 past 0 to −4 m/s — a bigger change than just stopping."}$j$::jsonb) where id = 'P1.8.q007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": 5, "t": 2, "m": 2}, "caption": "Impulse = 10 N·s = 10 kg·m/s of momentum gained."}$j$::jsonb) where id = 'P1.8.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "triangle", "F": 40, "t": 0.5, "m": 0.5}, "caption": "Same area (impulse); a longer, flatter triangle means a smaller peak force."}$j$::jsonb) where id = 'P1.8.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{v}", "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "p = mv = {m} × {v} = {p} kg·m/s."}$j$::jsonb) where id = 'P1.8.t049';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-diagram", "params": {"scene": "incline", "show": "forces", "m": "{m}", "angle": "{th}", "mu": 0}, "caption": "Gravity is the full weight {=10*m} N, acting for {t} s."}$j$::jsonb) where id = 'P1.8.t050';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "triangle", "F": "{F0}", "t": "{t1}", "m": "{m}", "u": 0}, "caption": "Triangle area = ½ × {F0} × {t1} = {J} N·s = momentum gained."}$j$::jsonb) where id = 'P1.8.t051';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "force-time", "params": {"shape": "constant", "F": "{F}", "t": "{dt}", "m": "{m}", "u": 0}, "caption": "Impulse F × Δt = {=m*u} N·s: exactly the momentum the ball had."}$j$::jsonb) where id = 'P1.8.t052';
update topic_notes set body = $j$## Quick summary
- If no external net force acts on a system, its TOTAL momentum stays the same: Σp before = Σp after.
- In a collision the two objects push each other with equal and opposite forces for the same time, so whatever momentum one loses, the other gains.
- Sticking together (perfectly inelastic): one common velocity afterwards. Momentum is conserved, kinetic energy is NOT (some becomes heat and sound).
- Recoil / explosion from rest: total momentum is 0 before, so afterwards the pieces have equal and opposite momenta.

::w[collision] {"m1": 2, "v1": 6, "m2": 1, "v2": 0, "type": "inelastic"} || Sticking: 2 kg at 6 m/s + 1 kg at rest → 3 kg at 4 m/s. The total momentum bar (12 kg·m/s) is the same before and after.

## Key ideas
- Always choose a positive direction; a velocity the other way is negative.
- Equal masses in an elastic head-on collision (one at rest) swap velocities.
- Recoil: the heavy object moves slowly, the light one fast — same SIZE of momentum (MV = mv).
- Momentum is conserved in every collision; kinetic energy only in elastic ones.

## See it move
::w[collision] {"m1": 2, "v1": 15, "m2": 50, "v2": 0, "type": "explosion"} || Recoil from rest: a skater (50 kg) throws a 2 kg ball at 15 m/s and moves back at 2 × 15/50 = 0.6 m/s. Total momentum stays 0.


## Formulas
:::formula
$$m_1u_1 + m_2u_2 = m_1v_1 + m_2v_2$$
Total momentum before = total momentum after (no external force).
- $u_1, u_2$: velocities before (m/s, with signs)
- $v_1, v_2$: velocities after (m/s)

**When:** Any collision or explosion of an isolated system.
:::
:::formula
$$v = \frac{m_1u_1 + m_2u_2}{m_1 + m_2}$$
Common velocity when the objects stick together.
- $v$: common velocity after (m/s)

**When:** 'They stick together', 'it embeds', 'they couple'.
:::
:::formula
$$0 = m_1v_1 + m_2v_2 \;\Rightarrow\; m_1v_1 = -m_2v_2$$
Recoil from rest: the two momenta are equal in size and opposite.
- $m_1, v_1$: first piece (e.g. bullet, ball)
- $m_2, v_2$: second piece (e.g. gun, skater)

**When:** Guns, throwing from rest on ice, explosions, a person jumping off a boat.
:::
:::formula
$$E_k = \frac{1}{2}mv^2$$
Kinetic energy — compare before and after to see whether a collision is elastic.
- $E_k$: kinetic energy (J)

**When:** 'How much kinetic energy is lost?'
:::

## Worked example
:::example A 3 kg trolley moving at 4 m/s hits a 1 kg trolley at rest and they stick together. Find their common speed and the kinetic energy lost.
---
1. Momentum before = 3 × 4 + 1 × 0 = 12 kg·m/s.
2. After: (3 + 1)v = 12 → v = 3 m/s.
3. KE before = ½ × 3 × 4² = 24 J; KE after = ½ × 4 × 3² = 18 J.
4. KE lost = 6 J (a quarter, = m₂/(m₁ + m₂) of the original).

**Answer:** 3 m/s, 6 J lost
:::

## Common mistakes
:::mistake
- Forgetting the minus sign for an object moving the other way.
- Dividing by only one mass after the objects stick together.
- Assuming kinetic energy is conserved in a sticking collision.
- In recoil, putting the masses the wrong way round (the heavy object moves SLOWLY).
- Forgetting grams → kilograms (bullets!).
:::

## No-calculator tricks
:::tip
- Sticking with the second one at rest: v = u × m₁/(m₁ + m₂), e.g. 6 × 2/3 = 4.
- Recoil: V = mv/M — do m × v first (0.02 × 400 = 8), then ÷ M.
:::$j$, updated_at = now() where lang = 'en' and topic_id = pg_temp.tid('csca_phy', 1, 9);
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u}", "m2": "{m2}", "v2": 0, "type": "inelastic"}, "caption": "Total momentum {p} kg·m/s before and after; afterwards it is shared by {M} kg → {v} m/s."}$j$::jsonb) where id = 'P1.9.t001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{v}", "m2": "{M}", "v2": 0, "type": "explosion"}, "caption": "Ball {p} kg·m/s one way, skater {p} kg·m/s the other way: total still 0."}$j$::jsonb) where id = 'P1.9.t002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{kg}", "v1": "{vb}", "m2": "{M}", "v2": 0, "type": "explosion"}, "caption": "Bullet {p} kg·m/s forward, rifle {p} kg·m/s backward (speeds scaled for display)."}$j$::jsonb) where id = 'P1.9.t003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": "{=-u2}", "type": "inelastic"}, "caption": "The 'before' bars point opposite ways; their sum {=pA-pB} kg·m/s is what the joined pair carries."}$j$::jsonb) where id = 'P1.9.t004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{u}", "m2": "{M}", "v2": 0, "type": "inelastic"}, "caption": "Momentum bars match before and after, but the speed after is only {v} m/s: KE {K1} J → {K2} J."}$j$::jsonb) where id = 'P1.9.t005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": 0, "type": "elastic"}, "caption": "Momentum passes from A to B"}$j$::jsonb) where id = 'P1.9.t006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{v1}", "m2": "{m2}", "v2": 0, "type": "explosion"}, "caption": "Pushing apart from rest"}$j$::jsonb) where id = 'P1.9.t007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{=max(0.5, v^2/20)}", "m": "{=min(m, 20)}", "track": "drop"}, "caption": "Energy of motion"}$j$::jsonb) where id = 'P1.9.t008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": "{=-u2}", "type": "inelastic"}, "caption": "Head-on: momenta partly cancel"}$j$::jsonb) where id = 'P1.9.t009';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": 0, "type": "inelastic"}, "caption": "They stick: one speed after"}$j$::jsonb) where id = 'P1.9.t010';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": "{u2}", "type": "inelastic"}, "caption": "Add the two momentum bars"}$j$::jsonb) where id = 'P1.9.t011';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u}", "m2": "{m2}", "v2": 0, "type": "inelastic"}, "caption": "They stick: one speed after"}$j$::jsonb) where id = 'P1.9.t012';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 3, "v1": 6, "m2": 2, "v2": 2, "type": "inelastic"}, "caption": "Same direction: the bars add"}$j$::jsonb) where id = 'P1.9.t013';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u}", "m2": "{m2}", "v2": 0, "type": "inelastic"}, "caption": "Momentum kept, KE partly lost"}$j$::jsonb) where id = 'P1.9.t014';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": "{=-u2}", "type": "inelastic"}, "caption": "Opposite bars partly cancel"}$j$::jsonb) where id = 'P1.9.t015';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 5, "m2": 4, "v2": 0, "type": "explosion"}, "caption": "Tool one way, astronaut the other"}$j$::jsonb) where id = 'P1.9.t016';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": "{u2}", "type": "elastic"}, "caption": "Momentum passes from A to B"}$j$::jsonb) where id = 'P1.9.t017';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 10, "m2": 5, "v2": 0, "type": "explosion"}, "caption": "Bullet and rifle: equal momenta, opposite ways"}$j$::jsonb) where id = 'P1.9.t018';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{v1}", "m2": "{m2}", "v2": 0, "type": "explosion"}, "caption": "Pushed apart by the spring"}$j$::jsonb) where id = 'P1.9.t019';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 3, "v1": 4, "m2": 6, "v2": 0, "type": "inelastic"}, "caption": "Engine + all the wagons move together"}$j$::jsonb) where id = 'P1.9.t020';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": 2, "v2": 0, "type": "elastic"}, "caption": "A’s lost momentum is B’s gain"}$j$::jsonb) where id = 'P1.9.t021';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": 0, "type": "elastic"}, "caption": "All the momentum after came from A"}$j$::jsonb) where id = 'P1.9.t022';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 20, "m2": 4, "v2": 0, "type": "inelastic"}, "caption": "The bullet stays inside"}$j$::jsonb) where id = 'P1.9.t023';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": 0, "type": "elastic"}, "caption": "A bounces back, B moves on"}$j$::jsonb) where id = 'P1.9.t024';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": "{u}", "m2": 1, "v2": 0, "type": "elastic"}, "caption": "Identical + elastic: A stops, B takes its speed"}$j$::jsonb) where id = 'P1.9.t025';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{M}", "v1": "{u}", "m2": "{m}", "v2": 0, "type": "inelastic"}, "caption": "The bag adds mass, not sideways momentum"}$j$::jsonb) where id = 'P1.9.t026';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": 4, "m2": "{m2}", "v2": 0, "type": "elastic"}, "caption": "Lost by A = gained by B"}$j$::jsonb) where id = 'P1.9.t027';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 6, "m2": 3, "v2": 0, "type": "explosion"}, "caption": "Equal momenta; the light piece is faster"}$j$::jsonb) where id = 'P1.9.t028';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{M}", "v1": "{u}", "m2": "{m}", "v2": "{u}", "type": "explosion"}, "caption": "The sand leaves at the cart’s speed"}$j$::jsonb) where id = 'P1.9.t029';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{M}", "v1": "{u}", "m2": 1, "v2": 0, "type": "explosion"}, "caption": "One half stops: the other carries all the momentum"}$j$::jsonb) where id = 'P1.9.t030';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 20, "m2": 4, "v2": 0, "type": "elastic"}, "caption": "The bullet goes through and keeps moving"}$j$::jsonb) where id = 'P1.9.t031';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{M}", "v1": "{u}", "m2": "{m}", "v2": "{=-w}", "type": "explosion"}, "caption": "Child back, cart forward"}$j$::jsonb) where id = 'P1.9.t032';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 4, "v1": 3, "m2": 6, "v2": 2, "type": "explosion"}, "caption": "The parts share the momentum"}$j$::jsonb) where id = 'P1.9.t033';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 3, "v1": 5, "m2": 2, "v2": 0, "type": "inelastic"}, "caption": "Units cancel in a ratio"}$j$::jsonb) where id = 'P1.9.t034';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "Momenta 3 and 4 at 90° → 5"}$j$::jsonb) where id = 'P1.9.t035';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "energy-ramp", "params": {"h": "{h}", "m": 1, "track": "drop"}, "caption": "The block’s KE turns into height"}$j$::jsonb) where id = 'P1.9.t036';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u}", "m2": "{m2}", "v2": 0, "type": "inelastic"}, "caption": "Stick, then slide to a stop"}$j$::jsonb) where id = 'P1.9.t037';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": 10, "m2": 5, "v2": 0, "type": "explosion"}, "caption": "Ball forward, skater back"}$j$::jsonb) where id = 'P1.9.t038';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{v1}", "m2": "{m2}", "v2": 0, "type": "explosion"}, "caption": "Spring energy → both kinetic energies"}$j$::jsonb) where id = 'P1.9.t039';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{v}", "m2": 5, "v2": 0, "type": "inelastic"}, "caption": "Catching = sticking"}$j$::jsonb) where id = 'P1.9.t040';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": 0, "type": "elastic"}, "caption": "Momentum kept; check the KE"}$j$::jsonb) where id = 'P1.9.t041';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 10, "m2": 5, "v2": 2, "type": "explosion"}, "caption": "Shell forward, cart pushed back"}$j$::jsonb) where id = 'P1.9.t042';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "vector-2d", "params": {"ax": 3, "ay": 0, "bx": 0, "by": 4, "op": "add"}, "caption": "3-4-5: the third piece cancels the other two"}$j$::jsonb) where id = 'P1.9.t043';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": 2, "m2": 5, "v2": 0, "type": "explosion"}, "caption": "Person one way, boat the other"}$j$::jsonb) where id = 'P1.9.t044';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u1}", "m2": "{m2}", "v2": "{=-u2}", "type": "inelastic"}, "caption": "Head-on: the bars partly cancel"}$j$::jsonb) where id = 'P1.9.t045';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 20, "m2": 4, "v2": 0, "type": "inelastic"}, "caption": "Stick first, then squash the spring"}$j$::jsonb) where id = 'P1.9.t046';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m}", "v1": "{v}", "m2": 5, "v2": 0, "type": "explosion"}, "caption": "Throw, bounce off the wall, catch"}$j$::jsonb) where id = 'P1.9.t047';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "projectile", "params": {"v0": 20, "angle": 45, "h0": 0}, "caption": "It bursts at the top of its path"}$j$::jsonb) where id = 'P1.9.t048';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 2, "v2": 0, "type": "elastic"}, "caption": "The 'total' momentum is the same before and after."}$j$::jsonb) where id = 'P1.9.q001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 6, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "Momentum 12 → 12 kg·m/s; KE 36 J → 24 J."}$j$::jsonb) where id = 'P1.9.q002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 4, "m2": 2, "v2": 0, "type": "elastic"}, "caption": "Equal masses, elastic: the moving cart stops, the other takes its velocity."}$j$::jsonb) where id = 'P1.9.q003';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 0.02, "v1": 400, "m2": 4, "v2": 0, "type": "explosion"}, "caption": "0.02 kg × 400 m/s = 8 kg·m/s forward, so the 4 kg gun moves back at 2 m/s."}$j$::jsonb) where id = 'P1.9.q004';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 6, "m2": 2, "v2": 0, "type": "explosion"}, "caption": "1 kg at 6 m/s one way, 2 kg at 3 m/s the other way: total 0."}$j$::jsonb) where id = 'P1.9.q005';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 6, "m2": 3, "v2": 0, "type": "explosion"}, "caption": "1 kg piece: 18 J; 3 kg piece: 6 J — same 6 kg·m/s each."}$j$::jsonb) where id = 'P1.9.q006';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 20, "v1": 5, "m2": 2, "v2": -5, "type": "inelastic"}, "caption": "Equal and opposite momentum changes; the light car's velocity changes far more."}$j$::jsonb) where id = 'P1.9.q007';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 1, "v1": 10, "m2": 5, "v2": 0, "type": "explosion"}, "caption": "Gas backwards, rocket forwards: total momentum unchanged."}$j$::jsonb) where id = 'P1.9.q008';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 3, "m2": 1, "v2": 0, "type": "inelastic"}, "caption": "6 kg·m/s before and after: 3 kg at 2 m/s."}$j$::jsonb) where id = 'P1.9.sp001';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": 2, "v1": 10, "m2": 50, "v2": 0, "type": "explosion"}, "caption": "Ball 20 kg·m/s forward, skater 20 kg·m/s backward."}$j$::jsonb) where id = 'P1.9.sp002';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{m1}", "v1": "{u}", "m2": "{m2}", "v2": 0, "type": "inelastic"}, "caption": "{=m1*u} kg·m/s shared by {=m1+m2} kg."}$j$::jsonb) where id = 'P1.9.t049';
update qgen_items set data = data || jsonb_build_object('visual', $j${"widget": "collision", "params": {"m1": "{M}", "v1": 0, "m2": "{m}", "v2": 0, "type": "explosion"}, "caption": "Momentum before = 0, so {M} × V = {m} × {v}."}$j$::jsonb) where id = 'P1.9.t050';
