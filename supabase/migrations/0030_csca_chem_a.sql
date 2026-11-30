-- CSCA Chemistry: engine items, English lessons, bank snapshots (part A).
create function pg_temp.tid(p_subject text, p_ch int, p_pos int) returns uuid language sql as $f$ select t.id from topics t join chapters c on c.id = t.chapter_id join subjects s on s.id = c.subject_id where s.code = p_subject and c.number = p_ch and t.position = p_pos limit 1 $f$;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 1, 1), 'en', $n$## Quick summary
- Matter: pure substances (elements, compounds) vs mixtures (solutions, colloids, suspensions).
- Physical change: no new substance (melting, evaporation, sublimation). Chemical change: new substances (burning, rusting).
- Colloids (particles 1–100 nm) show the Tyndall effect; solutions do not.

## Key ideas
- Allotropes: different forms of one element (O₂/O₃, diamond/graphite).
- Hydrated salts such as CuSO₄·5H₂O are pure compounds.

## Formulas
:::formula
$$\text{solution} < 1\ \text{nm} < \text{colloid} < 100\ \text{nm} < \text{suspension}$$
Particle sizes.

**When:** Tyndall-effect questions.
:::

## Worked example
:::example Is O₂ → O₃ a physical or chemical change?
---
1. O₃ is a different substance from O₂.
2. So a chemical change.

**Answer:** Chemical
:::

## Common mistakes
:::mistake
- Calling sublimation of dry ice chemical.
- Calling a mixture with fixed composition 'pure'.
:::

## No-calculator tricks
:::tip
- New substance? → chemical. Only state/shape? → physical.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 1, 2), 'en', $n$## Quick summary
- Balance equations by counting atoms of each element on both sides; change coefficients, never subscripts.
- Oxidation numbers: elements 0; O usually −2; H usually +1; sum = charge of the species.
- Ionic equations: write strong electrolytes as ions; keep precipitates, gases, water and weak electrolytes as formulas.

## Key ideas
- Balance O₂ last in combustions.
- Check charge balance in ionic equations.

## Formulas
:::formula
$$\sum \text{oxidation numbers} = \text{charge}$$
Oxidation-number rule.

**When:** Finding an element's oxidation number.
:::

## Worked example
:::example Balance C₃H₈ + O₂ → CO₂ + H₂O.
---
1. C: 3CO₂; H: 4H₂O.
2. O on the right: 6 + 4 = 10 → 5O₂.

**Answer:** C₃H₈ + 5O₂ → 3CO₂ + 4H₂O
:::

## Common mistakes
:::mistake
- Changing a subscript (H₂O → H₂O₂) to balance.
- Writing CaCO₃ as ions in an ionic equation.
:::

## No-calculator tricks
:::tip
- Hydrocarbon CₓHᵧ: O₂ needed = x + y/4.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 1, 3), 'en', $n$## Quick summary
- Molar concentration c = n/V (mol/L).
- pH = −lg[H⁺]; at 25 °C, pH + pOH = 14 and [H⁺][OH⁻] = 10⁻¹⁴.
- Strong acid: [H⁺] = c (×2 for H₂SO₄). Diluting ×10 moves pH one unit towards 7.

::w[number-line] {"intervals": "[0,7)", "min": 0, "max": 14, "points": [7]} || pH below 7 is acidic, 7 neutral (25 °C), above 7 basic.

## Key ideas
- c₁V₁ = c₂V₂ when diluting.
- Mixing equal volumes of strong acid and base of equal concentration → pH 7.

## Formulas
:::formula
$$c = \frac{n}{V},\quad \text{pH} = -\lg[\text{H}^+]$$
Concentration and pH.

**When:** Solution calculations.
:::

## Worked example
:::example Find the pH of 0.005 mol/L H₂SO₄.
---
1. [H⁺] = 2 × 0.005 = 0.01 mol/L.
2. pH = 2.

**Answer:** 2
:::

## Common mistakes
:::mistake
- Forgetting the factor 2 for H₂SO₄.
- Diluting an acid 'past' pH 7.
:::

## No-calculator tricks
:::tip
- pH of 10⁻ⁿ mol/L HCl = n; of 10⁻ⁿ mol/L NaOH = 14 − n.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 1, 4), 'en', $n$## Quick summary
- n = m/M = N/N_A = V/Vm (gases) = cV (solutions).
- N_A = 6.02 × 10²³ mol⁻¹; at STP Vm = 22.4 L/mol (gases only).
- Molar mass in g/mol equals the relative formula mass.

## Key ideas
- Water, ethanol, SO₃, CCl₄ are NOT gases at STP — no 22.4 for them.
- Count atoms/ions/electrons carefully in N_A judgement questions.

## Formulas
:::formula
$$n = \frac{m}{M} = \frac{N}{N_A} = \frac{V}{V_m} = cV$$
The mole bridge.

**When:** Every mole calculation.
:::

## Worked example
:::example How many molecules are in 4.4 g of CO₂?
---
1. n = 4.4/44 = 0.1 mol.
2. N = 0.1 N_A = 6.02 × 10²² molecules.

**Answer:** 0.1 N_A
:::

## Common mistakes
:::mistake
- Using 22.4 L for liquids or at non-STP conditions.
- Mixing molecules with atoms.
:::

## No-calculator tricks
:::tip
- 32 g of O₂, O₃ or any mix of them always has 2 mol of O atoms.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 1, 5), 'en', $n$## Quick summary
- PV = nRT (T in K, R = 8.31 J/(mol·K)).
- Avogadro: same T and P → equal volumes contain equal numbers of molecules.
- Same T and P: density ∝ molar mass; relative density to H₂ = M/2, to air = M/29.

::w[function-plotter] {"fn": "6/x", "xmin": 0.5, "xmax": 6, "ymin": 0, "ymax": 12, "mark_roots": false} || Constant T: PV = constant, so P falls as V grows.

## Key ideas
- Same T, V: P ∝ n. Same P, T: V ∝ n.
- Use kelvin: T = t + 273.

## Formulas
:::formula
$$PV = nRT,\quad \frac{\rho_1}{\rho_2} = \frac{M_1}{M_2}$$
Ideal gas relations.

**When:** Gas comparison questions.
:::

## Worked example
:::example A gas has density 2 times that of O₂ at the same T, P. Find its M.
---
1. ρ ∝ M.
2. M = 2 × 32 = 64 (e.g. SO₂).

**Answer:** 64 g/mol
:::

## Common mistakes
:::mistake
- Using °C in the ratios.
- Comparing masses instead of moles.
:::

## No-calculator tricks
:::tip
- Air ≈ 29 g/mol: lighter gases (NH₃, CH₄, H₂) rise.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 2, 1), 'en', $n$## Quick summary
- Metals: Na (reacts with water → NaOH + H₂), Al (reacts with acids AND NaOH), Fe (FeCl₂ with HCl, FeCl₃ with Cl₂), Cu (no H₂ with dilute acids).
- Non-metals: Cl₂ (bleaching with water: HClO), S, N (NH₃, HNO₃), C/Si.
- Oxides: acidic (CO₂, SO₂), basic (Na₂O, MgO), amphoteric (Al₂O₃).

## Key ideas
- Fe³⁺ + KSCN → blood red; Fe²⁺ + NaOH → white → grey-green → red-brown.
- NaHCO₃ decomposes on heating, Na₂CO₃ does not.
- Conc. H₂SO₄: drying agent, dehydrating, oxidising.

## Formulas
:::formula
$$2\text{Na}_2\text{O}_2 + 2\text{CO}_2 \rightarrow 2\text{Na}_2\text{CO}_3 + \text{O}_2$$
O₂ supply in breathing masks.

**When:** Na₂O₂ questions.
:::

## Worked example
:::example What forms when iron burns in chlorine? And with dilute HCl?
---
1. Cl₂ is a strong oxidant: FeCl₃.
2. HCl (weaker oxidant): FeCl₂ + H₂.

**Answer:** FeCl₃; FeCl₂
:::

## Common mistakes
:::mistake
- Saying Cu reacts with dilute HCl.
- Drying NH₃ with conc. H₂SO₄.
:::

## No-calculator tricks
:::tip
- Activity: K Ca Na Mg Al Zn Fe Sn Pb (H) Cu Hg Ag Pt Au.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 2, 2), 'en', $n$## Quick summary
- Alkanes (CₙH₂ₙ₊₂): substitution with Cl₂ in light. Alkenes (C=C): addition (Br₂, H₂, HCl), polymerisation, decolourise Br₂ water and KMnO₄.
- Benzene: stable ring; substitution, not easy addition; does not decolourise KMnO₄.
- Ethanol (–OH): reacts with Na; acetic acid (–COOH): acidic; together → ester (conc. H₂SO₄, heat).

## Key ideas
- Isomers: same formula, different structures (C₄H₁₀: 2; C₅H₁₂: 3).
- Functional group decides the reactions.

## Formulas
:::formula
$$\text{CH}_3\text{COOH} + \text{C}_2\text{H}_5\text{OH} \rightleftharpoons \text{CH}_3\text{COOC}_2\text{H}_5 + \text{H}_2\text{O}$$
Esterification.

**When:** Ester questions.
:::

## Worked example
:::example Which decolourises bromine water by addition: ethane, ethene or benzene?
---
1. Addition needs C=C.
2. Only ethene has it.

**Answer:** Ethene
:::

## Common mistakes
:::mistake
- Thinking benzene adds Br₂ like ethene.
- Counting the same structure twice in isomer counts.
:::

## No-calculator tricks
:::tip
- C₄H₁₀ → 2 isomers; C₅H₁₂ → 3; C₆H₁₄ → 5.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 2, 3), 'en', $n$## Quick summary
- Redox = electron transfer; oxidation numbers change.
- Oxidising agent: gains electrons, is reduced (number goes down). Reducing agent: loses electrons, is oxidised.
- Electrons lost = electrons gained — use it to balance and to count electron transfer.

## Key ideas
- Combination and decomposition may or may not be redox; displacement always is; double displacement never is.
- 'OIL RIG': Oxidation Is Loss, Reduction Is Gain.

## Formulas
:::formula
$$n(e^-)_{\text{lost}} = n(e^-)_{\text{gained}}$$
Electron conservation.

**When:** Electron-transfer counts.
:::

## Worked example
:::example In MnO₂ + 4HCl → MnCl₂ + Cl₂ + 2H₂O, how many electrons per Cl₂?
---
1. Mn +4 → +2: gains 2.
2. 2Cl⁻ → Cl₂: loses 2.

**Answer:** 2 e⁻
:::

## Common mistakes
:::mistake
- Counting all 4 HCl as oxidised.
- Mixing up 'oxidising agent' and 'oxidised'.
:::

## No-calculator tricks
:::tip
- Find the element whose number changes; ignore spectator atoms.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 2, 4), 'en', $n$## Quick summary
- Ions cannot coexist if they form a precipitate (Ba²⁺/SO₄²⁻, Ag⁺/Cl⁻), a gas (H⁺/CO₃²⁻), water/weak electrolyte (H⁺/OH⁻), or react by redox (Fe²⁺ with H⁺ + NO₃⁻).
- Watch the conditions: 'colourless' rules out Cu²⁺ (blue), Fe³⁺ (yellow), Fe²⁺ (pale green), MnO₄⁻ (purple).
- Tests: Cl⁻ — HNO₃ + AgNO₃ (white); SO₄²⁻ — HCl then BaCl₂ (white); NH₄⁺ — NaOH, warm, moist red litmus turns blue; Fe³⁺ — KSCN (red).

## Key ideas
- Ionic equations must balance both atoms and charge.
- Weak acids/bases and precipitates stay as formulas.

## Formulas
:::formula
$$\text{Ag}^+ + \text{Cl}^- \rightarrow \text{AgCl}\downarrow$$
Typical precipitate reaction.

**When:** Ion tests.
:::

## Worked example
:::example Can Na⁺, H⁺, CO₃²⁻, Cl⁻ coexist?
---
1. H⁺ + CO₃²⁻ → CO₂ + H₂O.
2. No.

**Answer:** No
:::

## Common mistakes
:::mistake
- Ignoring the acidic/basic or colourless condition.
- Testing Cl⁻ without first adding HNO₃.
:::

## No-calculator tricks
:::tip
- Read the condition first, then check pairs.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 3, 1), 'en', $n$## Quick summary
- Atom $^A_Z$X: protons Z, neutrons A − Z, electrons Z (neutral). Isotopes: same Z, different A.
- Across a period (left → right): radius ↓, metallic ↓, non-metallic ↑, highest oxide acid strength ↑.
- Down a group: radius ↑, metallic ↑; period number = number of shells; main-group number = outer electrons.

## Key ideas
- Isoelectronic ions: more protons → smaller (Na⁺ < F⁻).
- HF most stable hydride; HClO₄ strongest oxo-acid.

## Formulas
:::formula
$$N = A - Z$$
Neutrons.

**When:** Nuclide questions.
:::

## Worked example
:::example Compare the radii of Na⁺, Mg²⁺ and F⁻.
---
1. All have 10 electrons.
2. More protons pull harder: Mg²⁺ < Na⁺ < F⁻.

**Answer:** Mg²⁺ < Na⁺ < F⁻
:::

## Common mistakes
:::mistake
- Mixing up period and group numbers.
- Saying anions are smaller than their atoms.
:::

## No-calculator tricks
:::tip
- First 20 elements in order — learn them by heart.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 3, 2), 'en', $n$## Quick summary
- Ionic bonds (metal + non-metal), covalent bonds (non-metal + non-metal), metallic bonds.
- Polar vs non-polar molecules: symmetric shapes (CO₂ linear, CH₄ tetrahedral) cancel dipoles.
- Intermolecular forces (van der Waals, hydrogen bonds) decide boiling points of molecular substances; H-bonds from N–H, O–H, F–H.

## Key ideas
- NaOH, NH₄Cl contain both ionic and covalent bonds.
- Network solids (diamond, SiO₂): very high melting points.

## Formulas
:::formula
$$\text{b.p.: } \text{H}_2\text{O} > \text{H}_2\text{Te} > \text{H}_2\text{Se} > \text{H}_2\text{S}$$
Hydrogen bonding raises water's b.p.

**When:** Boiling-point comparisons.
:::

## Worked example
:::example Why does H₂O boil at 100 °C but H₂S at −60 °C?
---
1. Boiling separates molecules.
2. H₂O molecules form hydrogen bonds; H₂S does not.

**Answer:** Hydrogen bonding
:::

## Common mistakes
:::mistake
- Saying boiling breaks covalent bonds.
- Calling CO₂ polar because C=O is polar.
:::

## No-calculator tricks
:::tip
- Shape cancels dipoles: CO₂, BF₃, CH₄, CCl₄ are non-polar.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 3, 3), 'en', $n$## Quick summary
- Rate v = Δc/Δt; rates of species are in the ratio of the coefficients.
- Rate increases with concentration, temperature, surface area, catalyst.
- Le Chatelier: a disturbance shifts the equilibrium to oppose it. Catalysts change rate, not position. K depends only on T.

## Key ideas
- Pressure only matters for gases and only if gas moles differ.
- Exothermic forward: heating shifts left (K ↓).

## Formulas
:::formula
$$v = \frac{\Delta c}{\Delta t},\quad K = \frac{[C]^c[D]^d}{[A]^a[B]^b}$$
Rate and equilibrium constant.

**When:** Rate and K questions.
:::

## Worked example
:::example N₂ + 3H₂ ⇌ 2NH₃ (exothermic): effect of higher pressure and higher temperature?
---
1. Pressure: towards fewer gas moles → right.
2. Temperature: towards the endothermic side → left.

**Answer:** P↑ right; T↑ left
:::

## Common mistakes
:::mistake
- Thinking a catalyst raises the yield.
- Including solids in K.
:::

## No-calculator tricks
:::tip
- v(N₂) : v(H₂) : v(NH₃) = 1 : 3 : 2.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 3, 4), 'en', $n$## Quick summary
- Strong electrolytes ionise completely (strong acids, strong bases, most salts); weak ones partly (CH₃COOH, NH₃·H₂O, H₂O).
- Kw = [H⁺][OH⁻] = 10⁻¹⁴ at 25 °C.
- Salt hydrolysis: weak-acid salts (Na₂CO₃, CH₃COONa) are basic; weak-base salts (NH₄Cl) are acidic; strong–strong salts neutral.

## Key ideas
- Diluting a weak acid increases its degree of ionisation.
- Solubility ≠ strength: BaSO₄ is a strong electrolyte.

## Formulas
:::formula
$$K_w = [\text{H}^+][\text{OH}^-] = 1.0\times10^{-14}$$
Ion product of water (25 °C).

**When:** pH and [OH⁻] questions.
:::

## Worked example
:::example Is NH₄Cl solution acidic, basic or neutral?
---
1. NH₄⁺ + H₂O ⇌ NH₃·H₂O + H⁺.
2. Acidic.

**Answer:** Acidic
:::

## Common mistakes
:::mistake
- Saying 0.1 mol/L CH₃COOH has pH 1.
- Thinking Kw changes with acid added.
:::

## No-calculator tricks
:::tip
- 'Who is strong decides': strong acid + weak base → acidic salt.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 4, 1), 'en', $n$## Quick summary
- Dilute concentrated H₂SO₄ by adding acid to water slowly with stirring.
- Accurate solutions: weigh, dissolve in a beaker, cool, transfer to a volumetric flask, rinse, fill to the mark.
- Heating: test-tube mouth away from people; light alcohol lamps with a match; put out with the cap.

## Key ideas
- Weigh NaOH in a beaker (it absorbs water).
- Burettes and pipettes are rinsed with the solution they will hold.

## Formulas
:::formula
$$c_1V_1 = c_2V_2$$
Dilution.

**When:** Preparing solutions.
:::

## Worked example
:::example How do you make 100 mL of 1 mol/L NaCl?
---
1. n = 0.1 mol → m = 5.85 g.
2. Dissolve, transfer to a 100 mL volumetric flask, make up to the mark.

**Answer:** 5.85 g in a 100 mL volumetric flask
:::

## Common mistakes
:::mistake
- Pouring water into concentrated acid.
- Using a measuring cylinder for an accurate concentration.
:::

## No-calculator tricks
:::tip
- Look at the mark at eye level (bottom of the meniscus).
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 4, 2), 'en', $n$## Quick summary
- O₂: heat KMnO₄ or KClO₃ (MnO₂); collect over water. H₂: Zn + dilute H₂SO₄. CO₂: CaCO₃ + dilute HCl; collect by upward delivery (mouth up).
- NH₃: heat NH₄Cl + Ca(OH)₂; dry with soda lime; collect mouth down. Cl₂: MnO₂ + conc. HCl, heat; clean with saturated NaCl, dry with conc. H₂SO₄, absorb waste in NaOH.
- Tests: O₂ relights a glowing splint; H₂ pops; CO₂ turns limewater milky; NH₃ turns moist red litmus blue; Cl₂ turns moist starch-KI paper blue.

## Key ideas
- Collect by water only if the gas is not very soluble.
- Heavier than air (M > 29): mouth up.

## Formulas
:::formula
$$\text{MnO}_2 + 4\text{HCl(conc)} \xrightarrow{\Delta} \text{MnCl}_2 + \text{Cl}_2\uparrow + 2\text{H}_2\text{O}$$
Lab chlorine.

**When:** Cl₂ preparation.
:::

## Worked example
:::example Which drying agent suits NH₃?
---
1. NH₃ is basic: it reacts with conc. H₂SO₄ and CaCl₂.
2. Use soda lime (CaO + NaOH).

**Answer:** Soda lime
:::

## Common mistakes
:::mistake
- Collecting NH₃ over water.
- Using dilute HCl for Cl₂.
:::

## No-calculator tricks
:::tip
- M < 29 → mouth down (NH₃, H₂, CH₄).
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 4, 3), 'en', $n$## Quick summary
- Filtration: insoluble solid from liquid. Evaporation/crystallisation: dissolved solid from solution.
- Distillation: liquids with different boiling points (thermometer bulb at the side-arm, water in at the bottom).
- Extraction + separating funnel: solute more soluble in a second, immiscible solvent (I₂ into CCl₄); lower layer out of the bottom, upper from the top.

## Key ideas
- Ethanol cannot extract I₂ from water (they mix).
- Cooling crystallisation for KNO₃; evaporation for NaCl.

## Formulas
:::formula
$$\text{choose by property: solubility, boiling point, immiscibility}$$
Which method?

**When:** Separation questions.
:::

## Worked example
:::example How do you get iodine out of iodine water?
---
1. Add CCl₄, shake, let it separate (purple lower layer).
2. Run off the lower layer and distil off CCl₄.

**Answer:** Extraction with CCl₄
:::

## Common mistakes
:::mistake
- Using ethanol as an extracting solvent from water.
- Filtering two liquids that mix.
:::

## No-calculator tricks
:::tip
- Same phase, different b.p. → distil; immiscible → separating funnel.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into topic_notes (topic_id, lang, body) values (pg_temp.tid('csca_chem', 4, 4), 'en', $n$## Quick summary
- Haber process: N₂ + 3H₂ ⇌ 2NH₃ (exothermic): ~20–50 MPa, ~400–500 °C, iron catalyst; unreacted gases recycled.
- Contact process: 2SO₂ + O₂ ⇌ 2SO₃ over V₂O₅; SO₃ absorbed in 98% H₂SO₄.
- Chlor-alkali: electrolysis of brine → NaOH + H₂ + Cl₂.

## Key ideas
- The temperature is a compromise: yield vs rate.
- A catalyst only saves time.

## Formulas
:::formula
$$\text{N}_2 + 3\text{H}_2 \rightleftharpoons 2\text{NH}_3,\ \Delta H < 0$$
Ammonia synthesis.

**When:** Industrial-condition questions.
:::

## Worked example
:::example Why is high pressure used in the Haber process?
---
1. 4 mol gas → 2 mol gas.
2. Higher pressure shifts towards NH₃ and speeds the reaction.

**Answer:** Better yield and rate
:::

## Common mistakes
:::mistake
- Saying high temperature raises the NH₃ yield.
- Absorbing SO₃ in water.
:::

## No-calculator tricks
:::tip
- Recycling raises overall conversion without changing K.
:::$n$) on conflict (topic_id, lang) do update set body = excluded.body;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.q001', pg_temp.tid('csca_chem', 1, 1), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C1.1.q001","topic":"C1.1","level":1,"stems":["Which of the following is a pure substance?"],"options":["distilled water","air","salt water","steel"],"answer":0,"why_wrong":{"1":"Air is a mixture of N₂, O₂, Ar, CO₂ …","2":"Salt water is a solution (mixture).","3":"Steel is an alloy of Fe and C (mixture)."},"explanation":["A pure substance has a fixed composition: an element or a compound."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which of the following is a pure substance?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"salt water"},{"key":"b","text":"air"},{"key":"c","text":"steel"},{"key":"d","text":"distilled water"}]$j$::jsonb, 'engine:C1.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which of the following is a pure substance?$j$ and x.options = $j$[{"key":"a","text":"salt water"},{"key":"b","text":"air"},{"key":"c","text":"steel"},{"key":"d","text":"distilled water"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$A pure substance has a fixed composition: an element or a compound.

Why not the others:
- **A:** Salt water is a solution (mixture).
- **B:** Air is a mixture of N₂, O₂, Ar, CO₂ …
- **C:** Steel is an alloy of Fe and C (mixture).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.q002', pg_temp.tid('csca_chem', 1, 1), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C1.1.q002","topic":"C1.1","level":1,"stems":["Which change is a chemical change?"],"options":["iron rusting","ice melting","alcohol evaporating","iodine subliming"],"answer":0,"why_wrong":{"1":"Melting only changes the state.","2":"Evaporation is a change of state.","3":"Sublimation (solid → gas) is a change of state."},"explanation":["A chemical change makes new substances (rust = iron oxide)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.p001', pg_temp.tid('csca_chem', 1, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.1.p001","topic":"C1.1","level":2,"stems":{"pick_true":["Which statement is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"A colloid shows the Tyndall effect; a solution does not.","why":"Colloid particles (1–100 nm) scatter light."},{"text":"Sublimation is a change from solid directly to gas.","why":"Example: iodine, dry ice."},{"text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen.","why":"Different forms of the same element."},{"text":"CuSO₄·5H₂O is a pure compound.","why":"Hydrated salts have a fixed composition."}],"false":[{"text":"A mixture always has a fixed melting point.","why":"Pure substances have fixed melting points; mixtures melt over a range."},{"text":"Turning O₂ into O₃ is a physical change.","why":"A new substance forms: chemical change."},{"text":"Particles in a colloid are smaller than 1 nm.","why":"Colloids: 1–100 nm; solutions < 1 nm."},{"text":"Dry ice turning into CO₂ gas is a chemical change.","why":"Only the state changes (sublimation)."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"CuSO₄·5H₂O is a pure compound."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"CuSO₄·5H₂O is a pure compound."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only the state changes (sublimation).

Why not the others:
- **A:** True: Example: iodine, dry ice.
- **B:** True: Colloid particles (1–100 nm) scatter light.
- **D:** True: Hydrated salts have a fixed composition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"CuSO₄·5H₂O is a pure compound."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"CuSO₄·5H₂O is a pure compound."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Colloids: 1–100 nm; solutions < 1 nm.

Why not the others:
- **A:** True: Example: iodine, dry ice.
- **B:** True: Hydrated salts have a fixed composition.
- **D:** True: Colloid particles (1–100 nm) scatter light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Particles in a colloid are smaller than 1 nm."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Particles in a colloid are smaller than 1 nm."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Colloid particles (1–100 nm) scatter light.

Why not the others:
- **A:** False: Colloids: 1–100 nm; solutions < 1 nm.
- **B:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **C:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"CuSO₄·5H₂O is a pure compound."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"CuSO₄·5H₂O is a pure compound."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Pure substances have fixed melting points; mixtures melt over a range.

Why not the others:
- **A:** True: Different forms of the same element.
- **C:** True: Hydrated salts have a fixed composition.
- **D:** True: Example: iodine, dry ice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CuSO₄·5H₂O is a pure compound."},{"key":"b","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CuSO₄·5H₂O is a pure compound."},{"key":"b","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Only the state changes (sublimation).

Why not the others:
- **A:** True: Hydrated salts have a fixed composition.
- **C:** True: Different forms of the same element.
- **D:** True: Colloid particles (1–100 nm) scatter light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"b","text":"CuSO₄·5H₂O is a pure compound."},{"key":"c","text":"A mixture always has a fixed melting point."},{"key":"d","text":"Turning O₂ into O₃ is a physical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"b","text":"CuSO₄·5H₂O is a pure compound."},{"key":"c","text":"A mixture always has a fixed melting point."},{"key":"d","text":"Turning O₂ into O₃ is a physical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Hydrated salts have a fixed composition.

Why not the others:
- **A:** False: Only the state changes (sublimation).
- **C:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **D:** False: A new substance forms: chemical change.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"CuSO₄·5H₂O is a pure compound."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"CuSO₄·5H₂O is a pure compound."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Hydrated salts have a fixed composition.

Why not the others:
- **A:** False: A new substance forms: chemical change.
- **B:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **C:** False: Colloids: 1–100 nm; solutions < 1 nm.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"b","text":"Particles in a colloid are smaller than 1 nm."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"A mixture always has a fixed melting point."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"b","text":"Particles in a colloid are smaller than 1 nm."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"A mixture always has a fixed melting point."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Colloid particles (1–100 nm) scatter light.

Why not the others:
- **B:** False: Colloids: 1–100 nm; solutions < 1 nm.
- **C:** False: A new substance forms: chemical change.
- **D:** False: Pure substances have fixed melting points; mixtures melt over a range.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Different forms of the same element.

Why not the others:
- **A:** False: A new substance forms: chemical change.
- **B:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **C:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Different forms of the same element.

Why not the others:
- **A:** False: A new substance forms: chemical change.
- **B:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **C:** False: Colloids: 1–100 nm; solutions < 1 nm.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"c","text":"CuSO₄·5H₂O is a pure compound."},{"key":"d","text":"Particles in a colloid are smaller than 1 nm."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"c","text":"CuSO₄·5H₂O is a pure compound."},{"key":"d","text":"Particles in a colloid are smaller than 1 nm."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Colloids: 1–100 nm; solutions < 1 nm.

Why not the others:
- **A:** True: Example: iodine, dry ice.
- **B:** True: Different forms of the same element.
- **C:** True: Hydrated salts have a fixed composition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"b","text":"Turning O₂ into O₃ is a physical change."},{"key":"c","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"d","text":"A mixture always has a fixed melting point."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"b","text":"Turning O₂ into O₃ is a physical change."},{"key":"c","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"d","text":"A mixture always has a fixed melting point."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Colloid particles (1–100 nm) scatter light.

Why not the others:
- **A:** False: Only the state changes (sublimation).
- **B:** False: A new substance forms: chemical change.
- **D:** False: Pure substances have fixed melting points; mixtures melt over a range.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A mixture always has a fixed melting point."},{"key":"b","text":"Particles in a colloid are smaller than 1 nm."},{"key":"c","text":"Sublimation is a change from solid directly to gas."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A mixture always has a fixed melting point."},{"key":"b","text":"Particles in a colloid are smaller than 1 nm."},{"key":"c","text":"Sublimation is a change from solid directly to gas."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Example: iodine, dry ice.

Why not the others:
- **A:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **B:** False: Colloids: 1–100 nm; solutions < 1 nm.
- **D:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"b","text":"Turning O₂ into O₃ is a physical change."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"b","text":"Turning O₂ into O₃ is a physical change."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: A new substance forms: chemical change.

Why not the others:
- **A:** True: Colloid particles (1–100 nm) scatter light.
- **C:** True: Different forms of the same element.
- **D:** True: Example: iodine, dry ice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"b","text":"Particles in a colloid are smaller than 1 nm."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"b","text":"Particles in a colloid are smaller than 1 nm."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Colloid particles (1–100 nm) scatter light.

Why not the others:
- **B:** False: Colloids: 1–100 nm; solutions < 1 nm.
- **C:** False: A new substance forms: chemical change.
- **D:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CuSO₄·5H₂O is a pure compound."},{"key":"b","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CuSO₄·5H₂O is a pure compound."},{"key":"b","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: A new substance forms: chemical change.

Why not the others:
- **A:** True: Hydrated salts have a fixed composition.
- **B:** True: Different forms of the same element.
- **D:** True: Colloid particles (1–100 nm) scatter light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"CuSO₄·5H₂O is a pure compound."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"CuSO₄·5H₂O is a pure compound."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: A new substance forms: chemical change.

Why not the others:
- **A:** True: Example: iodine, dry ice.
- **B:** True: Colloid particles (1–100 nm) scatter light.
- **D:** True: Hydrated salts have a fixed composition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"b","text":"CuSO₄·5H₂O is a pure compound."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"b","text":"CuSO₄·5H₂O is a pure compound."},{"key":"c","text":"Turning O₂ into O₃ is a physical change."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: A new substance forms: chemical change.

Why not the others:
- **A:** True: Different forms of the same element.
- **B:** True: Hydrated salts have a fixed composition.
- **D:** True: Example: iodine, dry ice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"b","text":"Sublimation is a change from solid directly to gas."},{"key":"c","text":"A mixture always has a fixed melting point."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"b","text":"Sublimation is a change from solid directly to gas."},{"key":"c","text":"A mixture always has a fixed melting point."},{"key":"d","text":"A colloid shows the Tyndall effect; a solution does not."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Pure substances have fixed melting points; mixtures melt over a range.

Why not the others:
- **A:** True: Different forms of the same element.
- **B:** True: Example: iodine, dry ice.
- **D:** True: Colloid particles (1–100 nm) scatter light.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"Particles in a colloid are smaller than 1 nm."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"Particles in a colloid are smaller than 1 nm."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Different forms of the same element.

Why not the others:
- **A:** False: A new substance forms: chemical change.
- **C:** False: Only the state changes (sublimation).
- **D:** False: Colloids: 1–100 nm; solutions < 1 nm.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Particles in a colloid are smaller than 1 nm."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Particles in a colloid are smaller than 1 nm."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Different forms of the same element.

Why not the others:
- **A:** False: Colloids: 1–100 nm; solutions < 1 nm.
- **B:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **D:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"Sublimation is a change from solid directly to gas."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"Sublimation is a change from solid directly to gas."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Example: iodine, dry ice.

Why not the others:
- **A:** False: A new substance forms: chemical change.
- **C:** False: Colloids: 1–100 nm; solutions < 1 nm.
- **D:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CuSO₄·5H₂O is a pure compound."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"CuSO₄·5H₂O is a pure compound."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Particles in a colloid are smaller than 1 nm."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Hydrated salts have a fixed composition.

Why not the others:
- **B:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **C:** False: Colloids: 1–100 nm; solutions < 1 nm.
- **D:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CuSO₄·5H₂O is a pure compound."},{"key":"b","text":"Particles in a colloid are smaller than 1 nm."},{"key":"c","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"d","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CuSO₄·5H₂O is a pure compound."},{"key":"b","text":"Particles in a colloid are smaller than 1 nm."},{"key":"c","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"d","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Colloids: 1–100 nm; solutions < 1 nm.

Why not the others:
- **A:** True: Hydrated salts have a fixed composition.
- **C:** True: Colloid particles (1–100 nm) scatter light.
- **D:** True: Different forms of the same element.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A mixture always has a fixed melting point."},{"key":"b","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"c","text":"CuSO₄·5H₂O is a pure compound."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A mixture always has a fixed melting point."},{"key":"b","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"c","text":"CuSO₄·5H₂O is a pure compound."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Pure substances have fixed melting points; mixtures melt over a range.

Why not the others:
- **B:** True: Colloid particles (1–100 nm) scatter light.
- **C:** True: Hydrated salts have a fixed composition.
- **D:** True: Example: iodine, dry ice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Sublimation is a change from solid directly to gas."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Turning O₂ into O₃ is a physical change."},{"key":"b","text":"A mixture always has a fixed melting point."},{"key":"c","text":"Sublimation is a change from solid directly to gas."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Example: iodine, dry ice.

Why not the others:
- **A:** False: A new substance forms: chemical change.
- **B:** False: Pure substances have fixed melting points; mixtures melt over a range.
- **D:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Particles in a colloid are smaller than 1 nm."},{"key":"b","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Particles in a colloid are smaller than 1 nm."},{"key":"b","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"Sublimation is a change from solid directly to gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Colloids: 1–100 nm; solutions < 1 nm.

Why not the others:
- **B:** True: Colloid particles (1–100 nm) scatter light.
- **C:** True: Different forms of the same element.
- **D:** True: Example: iodine, dry ice.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Particles in a colloid are smaller than 1 nm."},{"key":"b","text":"Turning O₂ into O₃ is a physical change."},{"key":"c","text":"CuSO₄·5H₂O is a pure compound."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is correct?$j$ and x.options = $j$[{"key":"a","text":"Particles in a colloid are smaller than 1 nm."},{"key":"b","text":"Turning O₂ into O₃ is a physical change."},{"key":"c","text":"CuSO₄·5H₂O is a pure compound."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Hydrated salts have a fixed composition.

Why not the others:
- **A:** False: Colloids: 1–100 nm; solutions < 1 nm.
- **B:** False: A new substance forms: chemical change.
- **D:** False: Only the state changes (sublimation).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"CuSO₄·5H₂O is a pure compound."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sublimation is a change from solid directly to gas."},{"key":"b","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"c","text":"Dry ice turning into CO₂ gas is a chemical change."},{"key":"d","text":"CuSO₄·5H₂O is a pure compound."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Only the state changes (sublimation).

Why not the others:
- **A:** True: Example: iodine, dry ice.
- **B:** True: Different forms of the same element.
- **D:** True: Hydrated salts have a fixed composition.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"b","text":"Sublimation is a change from solid directly to gas."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb, 'engine:C1.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A colloid shows the Tyndall effect; a solution does not."},{"key":"b","text":"Sublimation is a change from solid directly to gas."},{"key":"c","text":"Ozone (O₃) and oxygen (O₂) are allotropes of oxygen."},{"key":"d","text":"Dry ice turning into CO₂ gas is a chemical change."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Only the state changes (sublimation).

Why not the others:
- **A:** True: Colloid particles (1–100 nm) scatter light.
- **B:** True: Example: iodine, dry ice.
- **C:** True: Different forms of the same element.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.q001', pg_temp.tid('csca_chem', 1, 2), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C1.2.q001","topic":"C1.2","level":1,"stems":["Which equation is correctly balanced?"],"options":["2H₂ + O₂ → 2H₂O","H₂ + O₂ → H₂O","2H₂ + O₂ → H₂O","H₂ + 2O₂ → 2H₂O"],"answer":0,"why_wrong":{"1":"O is not balanced: 2 on the left, 1 on the right.","2":"H: 4 on the left, 2 on the right.","3":"O: 4 on the left, 2 on the right."},"explanation":["Count each kind of atom on both sides: H 4 = 4, O 2 = 2."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.t001', pg_temp.tid('csca_chem', 1, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.2.t001","topic":"C1.2","level":2,"vars":{"k":{"set":[1]}},"variants":[{"stems":["In the balanced equation C₃H₈ + aO₂ → 3CO₂ + 4H₂O, what is a?"],"answer":"5","format":"int","distractors":[{"expr":"7","why":"O on the right: 3 × 2 + 4 = 10 atoms → 5 O₂."},{"expr":"10","why":"10 is the number of O ATOMS; O₂ has 2 each."},{"expr":"4","why":"Count the O in CO₂ too: 6 + 4 = 10."}],"solution":["Right side O atoms: 3 × 2 (CO₂) + 4 × 1 (H₂O) = 10.","a O₂ gives 2a O atoms: 2a = 10 → a = 5."]},{"stems":["In the balanced equation 2C₂H₆ + bO₂ → 4CO₂ + 6H₂O, what is b?"],"answer":"7","format":"int","distractors":[{"expr":"14","why":"14 is the number of O atoms; divide by 2."},{"expr":"5","why":"O: 4 × 2 + 6 = 14 atoms → 7 O₂."},{"expr":"6","why":"Count CO₂ oxygens: 8, plus 6 in water."}],"solution":["Right side O atoms: 4 × 2 + 6 = 14.","2b = 14 → b = 7."]},{"stems":["In the balanced equation 4NH₃ + cO₂ → 4NO + 6H₂O, what is c?"],"answer":"5","format":"int","distractors":[{"expr":"10","why":"10 O atoms = 5 O₂."},{"expr":"3","why":"O: 4 (NO) + 6 (H₂O) = 10 atoms."},{"expr":"6","why":"Count O in NO as well."}],"solution":["Right side O: 4 + 6 = 10 atoms.","c = 10/2 = 5."]}],"concept":["Balance one element at a time; leave O₂ (an element) for last."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the balanced equation 4NH₃ + cO₂ → 4NO + 6H₂O, what is c?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:C1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the balanced equation 4NH₃ + cO₂ → 4NO + 6H₂O, what is c?$j$ and x.options = $j$[{"key":"a","text":"6"},{"key":"b","text":"3"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$Right side O: 4 + 6 = 10 atoms.
c = 10/2 = 5.

Why not the others:
- **A:** Count O in NO as well.
- **B:** O: 4 (NO) + 6 (H₂O) = 10 atoms.
- **D:** 10 O atoms = 5 O₂.

> Balance one element at a time; leave O₂ (an element) for last.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the balanced equation C₃H₈ + aO₂ → 3CO₂ + 4H₂O, what is a?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:C1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the balanced equation C₃H₈ + aO₂ → 3CO₂ + 4H₂O, what is a?$j$ and x.options = $j$[{"key":"a","text":"10"},{"key":"b","text":"4"},{"key":"c","text":"7"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Right side O atoms: 3 × 2 (CO₂) + 4 × 1 (H₂O) = 10.
a O₂ gives 2a O atoms: 2a = 10 → a = 5.

Why not the others:
- **A:** 10 is the number of O ATOMS; O₂ has 2 each.
- **B:** Count the O in CO₂ too: 6 + 4 = 10.
- **C:** O on the right: 3 × 2 + 4 = 10 atoms → 5 O₂.

> Balance one element at a time; leave O₂ (an element) for last.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the balanced equation 2C₂H₆ + bO₂ → 4CO₂ + 6H₂O, what is b?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"14"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"5"}]$j$::jsonb, 'engine:C1.2.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the balanced equation 2C₂H₆ + bO₂ → 4CO₂ + 6H₂O, what is b?$j$ and x.options = $j$[{"key":"a","text":"14"},{"key":"b","text":"7"},{"key":"c","text":"6"},{"key":"d","text":"5"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Right side O atoms: 4 × 2 + 6 = 14.
2b = 14 → b = 7.

Why not the others:
- **A:** 14 is the number of O atoms; divide by 2.
- **C:** Count CO₂ oxygens: 8, plus 6 in water.
- **D:** O: 4 × 2 + 6 = 14 atoms → 7 O₂.

> Balance one element at a time; leave O₂ (an element) for last.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.q002', pg_temp.tid('csca_chem', 1, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C1.2.q002","topic":"C1.2","level":2,"stems":["What is the oxidation number of S in H₂SO₄?"],"options":["+6","+4","−2","+2"],"answer":0,"why_wrong":{"1":"+4 is S in SO₂ / H₂SO₃.","2":"−2 is S in H₂S.","3":"2(+1) + x + 4(−2) = 0 → x = +6."},"explanation":["H +1, O −2: 2 + x − 8 = 0 → x = +6."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.t001', pg_temp.tid('csca_chem', 1, 3), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C1.3.t001","topic":"C1.3","level":1,"vars":{"n":{"int":[1,5]}},"variants":[{"stems":["What is the pH of a {=10^(-n)|sci} mol/L HCl solution (25 °C)?"],"answer":"n","format":"int","distractors":[{"expr":"14-n","why":"That is the pH of NaOH of this concentration."},{"expr":"-n","why":"pH = −lg[H⁺], which is positive here."},{"expr":"n+1","why":"HCl is strong: [H⁺] = c."}],"solution":["HCl is a strong acid: [H⁺] = {=10^(-n)|sci} mol/L.","pH = −lg[H⁺] = {n}."]},{"stems":["What is the pH of a {=10^(-n)|sci} mol/L NaOH solution (25 °C)?"],"answer":"14-n","format":"int","distractors":[{"expr":"n","why":"That is pOH. pH = 14 − pOH."},{"expr":"14+n","why":"pH + pOH = 14."},{"expr":"7","why":"A base has pH > 7."}],"solution":["[OH⁻] = {=10^(-n)|sci} → pOH = {n}.","pH = 14 − {n} = {=14-n}."]}],"concept":["pH = −lg[H⁺]; at 25 °C pH + pOH = 14."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-1}$ mol/L NaOH solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"13"},{"key":"b","text":"1"},{"key":"c","text":"15"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-1}$ mol/L NaOH solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"13"},{"key":"b","text":"1"},{"key":"c","text":"15"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[OH⁻] = $1\times10^{-1}$ → pOH = 1.
pH = 14 − 1 = 13.

Why not the others:
- **B:** That is pOH. pH = 14 − pOH.
- **C:** pH + pOH = 14.
- **D:** A base has pH > 7.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-2}$ mol/L HCl solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"12"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-2}$ mol/L HCl solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"12"},{"key":"b","text":"3"},{"key":"c","text":"2"},{"key":"d","text":"−2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$HCl is a strong acid: [H⁺] = $1\times10^{-2}$ mol/L.
pH = −lg[H⁺] = 2.

Why not the others:
- **A:** That is the pH of NaOH of this concentration.
- **B:** HCl is strong: [H⁺] = c.
- **D:** pH = −lg[H⁺], which is positive here.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-3}$ mol/L NaOH solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"11"},{"key":"b","text":"17"},{"key":"c","text":"3"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-3}$ mol/L NaOH solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"17"},{"key":"c","text":"3"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$[OH⁻] = $1\times10^{-3}$ → pOH = 3.
pH = 14 − 3 = 11.

Why not the others:
- **B:** pH + pOH = 14.
- **C:** That is pOH. pH = 14 − pOH.
- **D:** A base has pH > 7.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-2}$ mol/L NaOH solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"16"},{"key":"c","text":"12"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-2}$ mol/L NaOH solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"16"},{"key":"c","text":"12"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = $1\times10^{-2}$ → pOH = 2.
pH = 14 − 2 = 12.

Why not the others:
- **A:** A base has pH > 7.
- **B:** pH + pOH = 14.
- **D:** That is pOH. pH = 14 − pOH.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-4}$ mol/L NaOH solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"7"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"18"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-4}$ mol/L NaOH solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"4"},{"key":"c","text":"10"},{"key":"d","text":"18"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = $1\times10^{-4}$ → pOH = 4.
pH = 14 − 4 = 10.

Why not the others:
- **A:** A base has pH > 7.
- **B:** That is pOH. pH = 14 − pOH.
- **D:** pH + pOH = 14.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-5}$ mol/L HCl solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−5"},{"key":"b","text":"5"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-5}$ mol/L HCl solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"−5"},{"key":"b","text":"5"},{"key":"c","text":"6"},{"key":"d","text":"9"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$HCl is a strong acid: [H⁺] = $1\times10^{-5}$ mol/L.
pH = −lg[H⁺] = 5.

Why not the others:
- **A:** pH = −lg[H⁺], which is positive here.
- **C:** HCl is strong: [H⁺] = c.
- **D:** That is the pH of NaOH of this concentration.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-4}$ mol/L HCl solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−4"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-4}$ mol/L HCl solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"−4"},{"key":"b","text":"4"},{"key":"c","text":"5"},{"key":"d","text":"10"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$HCl is a strong acid: [H⁺] = $1\times10^{-4}$ mol/L.
pH = −lg[H⁺] = 4.

Why not the others:
- **A:** pH = −lg[H⁺], which is positive here.
- **C:** HCl is strong: [H⁺] = c.
- **D:** That is the pH of NaOH of this concentration.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-3}$ mol/L HCl solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"11"},{"key":"b","text":"−3"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-3}$ mol/L HCl solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"−3"},{"key":"c","text":"3"},{"key":"d","text":"4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$HCl is a strong acid: [H⁺] = $1\times10^{-3}$ mol/L.
pH = −lg[H⁺] = 3.

Why not the others:
- **A:** That is the pH of NaOH of this concentration.
- **B:** pH = −lg[H⁺], which is positive here.
- **D:** HCl is strong: [H⁺] = c.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-1}$ mol/L HCl solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"−1"},{"key":"b","text":"13"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-1}$ mol/L HCl solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"−1"},{"key":"b","text":"13"},{"key":"c","text":"2"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$HCl is a strong acid: [H⁺] = $1\times10^{-1}$ mol/L.
pH = −lg[H⁺] = 1.

Why not the others:
- **A:** pH = −lg[H⁺], which is positive here.
- **B:** That is the pH of NaOH of this concentration.
- **C:** HCl is strong: [H⁺] = c.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the pH of a $1\times10^{-5}$ mol/L NaOH solution (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5"},{"key":"b","text":"19"},{"key":"c","text":"9"},{"key":"d","text":"7"}]$j$::jsonb, 'engine:C1.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the pH of a $1\times10^{-5}$ mol/L NaOH solution (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"5"},{"key":"b","text":"19"},{"key":"c","text":"9"},{"key":"d","text":"7"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = $1\times10^{-5}$ → pOH = 5.
pH = 14 − 5 = 9.

Why not the others:
- **A:** That is pOH. pH = 14 − pOH.
- **B:** pH + pOH = 14.
- **D:** A base has pH > 7.

> pH = −lg[H⁺]; at 25 °C pH + pOH = 14.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.t002', pg_temp.tid('csca_chem', 1, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.3.t002","topic":"C1.3","level":2,"vars":{"n":{"int":[1,4]},"f":{"set":[10,100]}},"variants":[{"stems":["A strong-acid solution has pH = {n}. It is diluted {f} times with water. What is the new pH?"],"answer":"n+lg(f)","format":"int","distractors":[{"expr":"n*f","why":"Each ×10 dilution raises the pH by 1 (not multiplies it)."},{"expr":"n-lg(f)","why":"Diluting an acid makes it LESS acidic: pH goes up."},{"expr":"n","why":"[H⁺] falls when the solution is diluted."}],"solution":["[H⁺] becomes 1/{f} of before.","pH rises by lg {f} = {=lg(f)} → {=n+lg(f)}."]}],"concept":["Dilute a strong acid ×10 → pH + 1 (never past 7)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.t003', pg_temp.tid('csca_chem', 1, 3), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C1.3.t003","topic":"C1.3","level":1,"contexts":[{"f":"NaOH","M":40},{"f":"NaCl","M":58.5},{"f":"KOH","M":56}],"vars":{"n":{"set":[0.1,0.2,0.5,1]},"V":{"set":[100,200,250,500]}},"derived":{"m":"n*M","c":"n/(V/1000)"},"constraints":["nice(c, 'dec2')","nice(m, 'dec1')"],"variants":[{"stems":["{m} g of {f} is dissolved to make {V} mL of solution. What is its molar concentration?"],"answer":"c","unit":"mol/L","format":"dec2","distractors":[{"expr":"n/V","why":"Change mL to L: {V} mL = {=V/1000} L."},{"expr":"m/(V/1000)","why":"Use moles (m/M), not grams."},{"expr":"n","why":"Divide the moles by the volume in L."}],"solution":["n = m/M = {m}/{M} = {n} mol.","c = n/V = {n}/{=V/1000} = {c} mol/L."]}],"concept":["c = n/V (V in litres)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$40 g of NaOH is dissolved to make 250 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"4 mol/L"},{"key":"c","text":"8 mol/L"},{"key":"d","text":"160 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$40 g of NaOH is dissolved to make 250 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"4 mol/L"},{"key":"c","text":"8 mol/L"},{"key":"d","text":"160 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = m/M = 40/40 = 1 mol.
c = n/V = 1/0.25 = 4 mol/L.

Why not the others:
- **A:** Divide the moles by the volume in L.
- **C:** A common slip value — recheck each step.
- **D:** Use moles (m/M), not grams.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 g of NaOH is dissolved to make 100 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"40 mol/L"},{"key":"b","text":"0.1 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"2 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4 g of NaOH is dissolved to make 100 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"40 mol/L"},{"key":"b","text":"0.1 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"2 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = m/M = 4/40 = 0.1 mol.
c = n/V = 0.1/0.1 = 1 mol/L.

Why not the others:
- **A:** Use moles (m/M), not grams.
- **B:** Divide the moles by the volume in L.
- **D:** A common slip value — recheck each step.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$56 g of KOH is dissolved to make 500 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"112 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"4 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$56 g of KOH is dissolved to make 500 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"112 mol/L"},{"key":"b","text":"2 mol/L"},{"key":"c","text":"1 mol/L"},{"key":"d","text":"4 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = m/M = 56/56 = 1 mol.
c = n/V = 1/0.5 = 2 mol/L.

Why not the others:
- **A:** Use moles (m/M), not grams.
- **C:** Divide the moles by the volume in L.
- **D:** A common slip value — recheck each step.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$11.7 g of NaCl is dissolved to make 500 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.8 mol/L"},{"key":"c","text":"0.4 mol/L"},{"key":"d","text":"23.4 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$11.7 g of NaCl is dissolved to make 500 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"0.8 mol/L"},{"key":"c","text":"0.4 mol/L"},{"key":"d","text":"23.4 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = m/M = 11.7/58.5 = 0.2 mol.
c = n/V = 0.2/0.5 = 0.4 mol/L.

Why not the others:
- **A:** Divide the moles by the volume in L.
- **B:** A common slip value — recheck each step.
- **D:** Use moles (m/M), not grams.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 g of NaOH is dissolved to make 250 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"16 mol/L"},{"key":"b","text":"0.8 mol/L"},{"key":"c","text":"0.4 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4 g of NaOH is dissolved to make 250 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"16 mol/L"},{"key":"b","text":"0.8 mol/L"},{"key":"c","text":"0.4 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = m/M = 4/40 = 0.1 mol.
c = n/V = 0.1/0.25 = 0.4 mol/L.

Why not the others:
- **A:** Use moles (m/M), not grams.
- **B:** A common slip value — recheck each step.
- **D:** Divide the moles by the volume in L.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$11.2 g of KOH is dissolved to make 100 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"4 mol/L"},{"key":"c","text":"112 mol/L"},{"key":"d","text":"2 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$11.2 g of KOH is dissolved to make 100 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"0.2 mol/L"},{"key":"b","text":"4 mol/L"},{"key":"c","text":"112 mol/L"},{"key":"d","text":"2 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = m/M = 11.2/56 = 0.2 mol.
c = n/V = 0.2/0.1 = 2 mol/L.

Why not the others:
- **A:** Divide the moles by the volume in L.
- **B:** A common slip value — recheck each step.
- **C:** Use moles (m/M), not grams.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5.6 g of KOH is dissolved to make 100 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"56 mol/L"},{"key":"c","text":"2 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5.6 g of KOH is dissolved to make 100 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"56 mol/L"},{"key":"c","text":"2 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n = m/M = 5.6/56 = 0.1 mol.
c = n/V = 0.1/0.1 = 1 mol/L.

Why not the others:
- **B:** Use moles (m/M), not grams.
- **C:** A common slip value — recheck each step.
- **D:** Divide the moles by the volume in L.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5.6 g of KOH is dissolved to make 200 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"28 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5.6 g of KOH is dissolved to make 200 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"28 mol/L"},{"key":"c","text":"0.5 mol/L"},{"key":"d","text":"0.1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = m/M = 5.6/56 = 0.1 mol.
c = n/V = 0.1/0.2 = 0.5 mol/L.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** Use moles (m/M), not grams.
- **D:** Divide the moles by the volume in L.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$11.7 g of NaCl is dissolved to make 200 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"58.5 mol/L"},{"key":"b","text":"0.2 mol/L"},{"key":"c","text":"2 mol/L"},{"key":"d","text":"1 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$11.7 g of NaCl is dissolved to make 200 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"58.5 mol/L"},{"key":"b","text":"0.2 mol/L"},{"key":"c","text":"2 mol/L"},{"key":"d","text":"1 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = m/M = 11.7/58.5 = 0.2 mol.
c = n/V = 0.2/0.2 = 1 mol/L.

Why not the others:
- **A:** Use moles (m/M), not grams.
- **B:** Divide the moles by the volume in L.
- **C:** A common slip value — recheck each step.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$8 g of NaOH is dissolved to make 200 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"40 mol/L"},{"key":"c","text":"2 mol/L"},{"key":"d","text":"0.2 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$8 g of NaOH is dissolved to make 200 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"1 mol/L"},{"key":"b","text":"40 mol/L"},{"key":"c","text":"2 mol/L"},{"key":"d","text":"0.2 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n = m/M = 8/40 = 0.2 mol.
c = n/V = 0.2/0.2 = 1 mol/L.

Why not the others:
- **B:** Use moles (m/M), not grams.
- **C:** A common slip value — recheck each step.
- **D:** Divide the moles by the volume in L.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4 g of NaOH is dissolved to make 500 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.1 mol/L"},{"key":"b","text":"0.2 mol/L"},{"key":"c","text":"0.4 mol/L"},{"key":"d","text":"8 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4 g of NaOH is dissolved to make 500 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/L"},{"key":"b","text":"0.2 mol/L"},{"key":"c","text":"0.4 mol/L"},{"key":"d","text":"8 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = m/M = 4/40 = 0.1 mol.
c = n/V = 0.1/0.5 = 0.2 mol/L.

Why not the others:
- **A:** Divide the moles by the volume in L.
- **C:** A common slip value — recheck each step.
- **D:** Use moles (m/M), not grams.

> c = n/V (V in litres).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$58.5 g of NaCl is dissolved to make 200 mL of solution. What is its molar concentration?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"292.5 mol/L"},{"key":"b","text":"1 mol/L"},{"key":"c","text":"5 mol/L"},{"key":"d","text":"10 mol/L"}]$j$::jsonb, 'engine:C1.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$58.5 g of NaCl is dissolved to make 200 mL of solution. What is its molar concentration?$j$ and x.options = $j$[{"key":"a","text":"292.5 mol/L"},{"key":"b","text":"1 mol/L"},{"key":"c","text":"5 mol/L"},{"key":"d","text":"10 mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = m/M = 58.5/58.5 = 1 mol.
c = n/V = 1/0.2 = 5 mol/L.

Why not the others:
- **A:** Use moles (m/M), not grams.
- **B:** Divide the moles by the volume in L.
- **D:** A common slip value — recheck each step.

> c = n/V (V in litres).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t001', pg_temp.tid('csca_chem', 1, 4), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C1.4.t001","topic":"C1.4","level":1,"contexts":[{"f":"H₂O","M":18},{"f":"CO₂","M":44},{"f":"NaOH","M":40},{"f":"NaCl","M":58.5},{"f":"CaCO₃","M":100},{"f":"H₂SO₄","M":98},{"f":"NH₃","M":17},{"f":"O₂","M":32},{"f":"CH₄","M":16},{"f":"HCl","M":36.5}],"vars":{"n":{"set":[0.1,0.2,0.25,0.5,1,2,3]}},"derived":{"m":"n*M"},"constraints":["nice(m, 'dec1')"],"variants":[{"stems":["How many moles are in {m} g of {f}?"],"answer":"n","unit":"mol","format":"auto","distractors":[{"expr":"m*M","why":"n = m/M: divide by the molar mass."},{"expr":"M/m","why":"n = m ÷ M, not M ÷ m."},{"expr":"n*2","why":"M of {f} = {M} g/mol."}],"solution":["M({f}) = {M} g/mol.","n = m/M = {m}/{M} = {n} mol."]},{"stems":["What is the mass of {n} mol of {f}?"],"answer":"m","unit":"g","format":"dec1","distractors":[{"expr":"n/M","why":"m = nM: multiply."},{"expr":"M","why":"That is the mass of 1 mol."},{"expr":"m*2","why":"Use M({f}) = {M} g/mol."}],"solution":["m = nM = {n} × {M} = {m} g."]}],"concept":["n = m/M; molar mass in g/mol = relative formula mass."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t002', pg_temp.tid('csca_chem', 1, 4), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C1.4.t002","topic":"C1.4","level":1,"contexts":[{"f":"O₂","M":32},{"f":"CO₂","M":44},{"f":"N₂","M":28},{"f":"CH₄","M":16},{"f":"NH₃","M":17},{"f":"SO₂","M":64}],"vars":{"n":{"set":[0.1,0.2,0.25,0.5,1,2,3]}},"derived":{"V":"n*22.4","N":"n*6.02"},"constraints":["nice(V, 'dec2')"],"variants":[{"stems":["What volume does {n} mol of {f} occupy at STP?"],"answer":"V","unit":"L","format":"dec2","distractors":[{"expr":"n*24","why":"At STP (0 °C, 101 kPa) Vm = 22.4 L/mol."},{"expr":"22.4/n","why":"V = n × Vm."},{"expr":"n*M","why":"That is the mass in grams."}],"solution":["V = n × 22.4 = {n} × 22.4 = {V} L."]},{"stems":["{V} L of {f} at STP contains how many molecules?"],"answer_text":"{n} $N_A$","distractors":[{"text":"{V} $N_A$","why":"Change L to mol first: n = V/22.4."},{"text":"{=2*n} $N_A$","why":"Count molecules, not atoms."},{"text":"{=n/2} $N_A$","why":"N = n × N_A; nothing is halved for a molecule count."}],"solution":["n = {V}/22.4 = {n} mol.","N = n·N_A = {n} $N_A$ (= {n} × 6.02×10²³)."]}],"concept":["At STP: 1 mol gas = 22.4 L; N = n·N_A."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$11.2 L of N₂ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.25 $N_A$"},{"key":"b","text":"0.5 $N_A$"},{"key":"c","text":"11.2 $N_A$"},{"key":"d","text":"1 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$11.2 L of N₂ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"0.25 $N_A$"},{"key":"b","text":"0.5 $N_A$"},{"key":"c","text":"11.2 $N_A$"},{"key":"d","text":"1 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 11.2/22.4 = 0.5 mol.
N = n·N_A = 0.5 $N_A$ (= 0.5 × 6.02×10²³).

Why not the others:
- **A:** N = n × N_A; nothing is halved for a molecule count.
- **C:** Change L to mol first: n = V/22.4.
- **D:** Count molecules, not atoms.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 0.1 mol of CH₄ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"224 L"},{"key":"b","text":"1.6 L"},{"key":"c","text":"2.4 L"},{"key":"d","text":"2.24 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 0.1 mol of CH₄ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"224 L"},{"key":"b","text":"1.6 L"},{"key":"c","text":"2.4 L"},{"key":"d","text":"2.24 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = n × 22.4 = 0.1 × 22.4 = 2.24 L.

Why not the others:
- **A:** V = n × Vm.
- **B:** That is the mass in grams.
- **C:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.24 L of CH₄ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.2 $N_A$"},{"key":"b","text":"0.1 $N_A$"},{"key":"c","text":"2.24 $N_A$"},{"key":"d","text":"0.05 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2.24 L of CH₄ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"0.2 $N_A$"},{"key":"b","text":"0.1 $N_A$"},{"key":"c","text":"2.24 $N_A$"},{"key":"d","text":"0.05 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 2.24/22.4 = 0.1 mol.
N = n·N_A = 0.1 $N_A$ (= 0.1 × 6.02×10²³).

Why not the others:
- **A:** Count molecules, not atoms.
- **C:** Change L to mol first: n = V/22.4.
- **D:** N = n × N_A; nothing is halved for a molecule count.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 0.25 mol of O₂ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"89.6 L"},{"key":"b","text":"6 L"},{"key":"c","text":"5.6 L"},{"key":"d","text":"8 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 0.25 mol of O₂ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"89.6 L"},{"key":"b","text":"6 L"},{"key":"c","text":"5.6 L"},{"key":"d","text":"8 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = n × 22.4 = 0.25 × 22.4 = 5.6 L.

Why not the others:
- **A:** V = n × Vm.
- **B:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.
- **D:** That is the mass in grams.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4.48 L of SO₂ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4.48 $N_A$"},{"key":"b","text":"0.2 $N_A$"},{"key":"c","text":"0.1 $N_A$"},{"key":"d","text":"0.4 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4.48 L of SO₂ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"4.48 $N_A$"},{"key":"b","text":"0.2 $N_A$"},{"key":"c","text":"0.1 $N_A$"},{"key":"d","text":"0.4 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 4.48/22.4 = 0.2 mol.
N = n·N_A = 0.2 $N_A$ (= 0.2 × 6.02×10²³).

Why not the others:
- **A:** Change L to mol first: n = V/22.4.
- **C:** N = n × N_A; nothing is halved for a molecule count.
- **D:** Count molecules, not atoms.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 0.25 mol of CO₂ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"6 L"},{"key":"b","text":"11 L"},{"key":"c","text":"89.6 L"},{"key":"d","text":"5.6 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 0.25 mol of CO₂ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"6 L"},{"key":"b","text":"11 L"},{"key":"c","text":"89.6 L"},{"key":"d","text":"5.6 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = n × 22.4 = 0.25 × 22.4 = 5.6 L.

Why not the others:
- **A:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.
- **B:** That is the mass in grams.
- **C:** V = n × Vm.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$44.8 L of CH₄ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 $N_A$"},{"key":"b","text":"4 $N_A$"},{"key":"c","text":"44.8 $N_A$"},{"key":"d","text":"1 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$44.8 L of CH₄ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"2 $N_A$"},{"key":"b","text":"4 $N_A$"},{"key":"c","text":"44.8 $N_A$"},{"key":"d","text":"1 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n = 44.8/22.4 = 2 mol.
N = n·N_A = 2 $N_A$ (= 2 × 6.02×10²³).

Why not the others:
- **B:** Count molecules, not atoms.
- **C:** Change L to mol first: n = V/22.4.
- **D:** N = n × N_A; nothing is halved for a molecule count.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 1 mol of CO₂ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"44 L"},{"key":"c","text":"44.8 L"},{"key":"d","text":"24 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 1 mol of CO₂ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"44 L"},{"key":"c","text":"44.8 L"},{"key":"d","text":"24 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V = n × 22.4 = 1 × 22.4 = 22.4 L.

Why not the others:
- **B:** That is the mass in grams.
- **C:** A common slip value — recheck each step.
- **D:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4.48 L of NH₃ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.4 $N_A$"},{"key":"b","text":"4.48 $N_A$"},{"key":"c","text":"0.2 $N_A$"},{"key":"d","text":"0.1 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4.48 L of NH₃ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"0.4 $N_A$"},{"key":"b","text":"4.48 $N_A$"},{"key":"c","text":"0.2 $N_A$"},{"key":"d","text":"0.1 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = 4.48/22.4 = 0.2 mol.
N = n·N_A = 0.2 $N_A$ (= 0.2 × 6.02×10²³).

Why not the others:
- **A:** Count molecules, not atoms.
- **B:** Change L to mol first: n = V/22.4.
- **D:** N = n × N_A; nothing is halved for a molecule count.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 0.5 mol of SO₂ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"44.8 L"},{"key":"b","text":"11.2 L"},{"key":"c","text":"12 L"},{"key":"d","text":"32 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 0.5 mol of SO₂ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"44.8 L"},{"key":"b","text":"11.2 L"},{"key":"c","text":"12 L"},{"key":"d","text":"32 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = n × 22.4 = 0.5 × 22.4 = 11.2 L.

Why not the others:
- **A:** V = n × Vm.
- **C:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.
- **D:** That is the mass in grams.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$22.4 L of NH₃ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2 $N_A$"},{"key":"b","text":"22.4 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"1 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$22.4 L of NH₃ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"2 $N_A$"},{"key":"b","text":"22.4 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"1 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = 22.4/22.4 = 1 mol.
N = n·N_A = 1 $N_A$ (= 1 × 6.02×10²³).

Why not the others:
- **A:** Count molecules, not atoms.
- **B:** Change L to mol first: n = V/22.4.
- **C:** N = n × N_A; nothing is halved for a molecule count.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4.48 L of CH₄ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.4 $N_A$"},{"key":"b","text":"0.1 $N_A$"},{"key":"c","text":"4.48 $N_A$"},{"key":"d","text":"0.2 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4.48 L of CH₄ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"0.4 $N_A$"},{"key":"b","text":"0.1 $N_A$"},{"key":"c","text":"4.48 $N_A$"},{"key":"d","text":"0.2 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = 4.48/22.4 = 0.2 mol.
N = n·N_A = 0.2 $N_A$ (= 0.2 × 6.02×10²³).

Why not the others:
- **A:** Count molecules, not atoms.
- **B:** N = n × N_A; nothing is halved for a molecule count.
- **C:** Change L to mol first: n = V/22.4.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 0.2 mol of SO₂ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"112 L"},{"key":"b","text":"4.8 L"},{"key":"c","text":"4.48 L"},{"key":"d","text":"12.8 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 0.2 mol of SO₂ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"112 L"},{"key":"b","text":"4.8 L"},{"key":"c","text":"4.48 L"},{"key":"d","text":"12.8 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = n × 22.4 = 0.2 × 22.4 = 4.48 L.

Why not the others:
- **A:** V = n × Vm.
- **B:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.
- **D:** That is the mass in grams.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.24 L of O₂ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.05 $N_A$"},{"key":"b","text":"0.2 $N_A$"},{"key":"c","text":"0.1 $N_A$"},{"key":"d","text":"2.24 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2.24 L of O₂ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"0.05 $N_A$"},{"key":"b","text":"0.2 $N_A$"},{"key":"c","text":"0.1 $N_A$"},{"key":"d","text":"2.24 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = 2.24/22.4 = 0.1 mol.
N = n·N_A = 0.1 $N_A$ (= 0.1 × 6.02×10²³).

Why not the others:
- **A:** N = n × N_A; nothing is halved for a molecule count.
- **B:** Count molecules, not atoms.
- **D:** Change L to mol first: n = V/22.4.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$44.8 L of CO₂ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"4 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"2 $N_A$"},{"key":"d","text":"44.8 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$44.8 L of CO₂ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"4 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"2 $N_A$"},{"key":"d","text":"44.8 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = 44.8/22.4 = 2 mol.
N = n·N_A = 2 $N_A$ (= 2 × 6.02×10²³).

Why not the others:
- **A:** Count molecules, not atoms.
- **B:** N = n × N_A; nothing is halved for a molecule count.
- **D:** Change L to mol first: n = V/22.4.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 0.1 mol of SO₂ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2.4 L"},{"key":"b","text":"224 L"},{"key":"c","text":"6.4 L"},{"key":"d","text":"2.24 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 0.1 mol of SO₂ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"2.4 L"},{"key":"b","text":"224 L"},{"key":"c","text":"6.4 L"},{"key":"d","text":"2.24 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = n × 22.4 = 0.1 × 22.4 = 2.24 L.

Why not the others:
- **A:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.
- **B:** V = n × Vm.
- **C:** That is the mass in grams.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 2 mol of SO₂ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"11.2 L"},{"key":"b","text":"128 L"},{"key":"c","text":"44.8 L"},{"key":"d","text":"48 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 2 mol of SO₂ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"11.2 L"},{"key":"b","text":"128 L"},{"key":"c","text":"44.8 L"},{"key":"d","text":"48 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = n × 22.4 = 2 × 22.4 = 44.8 L.

Why not the others:
- **A:** V = n × Vm.
- **B:** That is the mass in grams.
- **D:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 0.2 mol of NH₃ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"3.4 L"},{"key":"b","text":"112 L"},{"key":"c","text":"4.8 L"},{"key":"d","text":"4.48 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 0.2 mol of NH₃ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"3.4 L"},{"key":"b","text":"112 L"},{"key":"c","text":"4.8 L"},{"key":"d","text":"4.48 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = n × 22.4 = 0.2 × 22.4 = 4.48 L.

Why not the others:
- **A:** That is the mass in grams.
- **B:** V = n × Vm.
- **C:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 1 mol of CH₄ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"24 L"},{"key":"b","text":"22.4 L"},{"key":"c","text":"44.8 L"},{"key":"d","text":"16 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 1 mol of CH₄ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"24 L"},{"key":"b","text":"22.4 L"},{"key":"c","text":"44.8 L"},{"key":"d","text":"16 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V = n × 22.4 = 1 × 22.4 = 22.4 L.

Why not the others:
- **A:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.
- **C:** A common slip value — recheck each step.
- **D:** That is the mass in grams.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$5.6 L of CH₄ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"$\\frac{1}{8}$ $N_A$"},{"key":"b","text":"0.25 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"5.6 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$5.6 L of CH₄ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"$\\frac{1}{8}$ $N_A$"},{"key":"b","text":"0.25 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"5.6 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 5.6/22.4 = 0.25 mol.
N = n·N_A = 0.25 $N_A$ (= 0.25 × 6.02×10²³).

Why not the others:
- **A:** N = n × N_A; nothing is halved for a molecule count.
- **C:** Count molecules, not atoms.
- **D:** Change L to mol first: n = V/22.4.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 3 mol of NH₃ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"72 L"},{"key":"b","text":"134.4 L"},{"key":"c","text":"67.2 L"},{"key":"d","text":"51 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 3 mol of NH₃ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"72 L"},{"key":"b","text":"134.4 L"},{"key":"c","text":"67.2 L"},{"key":"d","text":"51 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V = n × 22.4 = 3 × 22.4 = 67.2 L.

Why not the others:
- **A:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.
- **B:** A common slip value — recheck each step.
- **D:** That is the mass in grams.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$22.4 L of SO₂ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.5 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"22.4 $N_A$"},{"key":"d","text":"2 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$22.4 L of SO₂ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"0.5 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"22.4 $N_A$"},{"key":"d","text":"2 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 22.4/22.4 = 1 mol.
N = n·N_A = 1 $N_A$ (= 1 × 6.02×10²³).

Why not the others:
- **A:** N = n × N_A; nothing is halved for a molecule count.
- **C:** Change L to mol first: n = V/22.4.
- **D:** Count molecules, not atoms.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.24 L of NH₃ at STP contains how many molecules?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.1 $N_A$"},{"key":"b","text":"2.24 $N_A$"},{"key":"c","text":"0.05 $N_A$"},{"key":"d","text":"0.2 $N_A$"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2.24 L of NH₃ at STP contains how many molecules?$j$ and x.options = $j$[{"key":"a","text":"0.1 $N_A$"},{"key":"b","text":"2.24 $N_A$"},{"key":"c","text":"0.05 $N_A$"},{"key":"d","text":"0.2 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n = 2.24/22.4 = 0.1 mol.
N = n·N_A = 0.1 $N_A$ (= 0.1 × 6.02×10²³).

Why not the others:
- **B:** Change L to mol first: n = V/22.4.
- **C:** N = n × N_A; nothing is halved for a molecule count.
- **D:** Count molecules, not atoms.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What volume does 2 mol of CO₂ occupy at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"48 L"},{"key":"b","text":"11.2 L"},{"key":"c","text":"88 L"},{"key":"d","text":"44.8 L"}]$j$::jsonb, 'engine:C1.4.t002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What volume does 2 mol of CO₂ occupy at STP?$j$ and x.options = $j$[{"key":"a","text":"48 L"},{"key":"b","text":"11.2 L"},{"key":"c","text":"88 L"},{"key":"d","text":"44.8 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V = n × 22.4 = 2 × 22.4 = 44.8 L.

Why not the others:
- **A:** At STP (0 °C, 101 kPa) Vm = 22.4 L/mol.
- **B:** V = n × Vm.
- **C:** That is the mass in grams.

> At STP: 1 mol gas = 22.4 L; N = n·N_A.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.p001', pg_temp.tid('csca_chem', 1, 4), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.4.p001","topic":"C1.4","level":3,"stems":{"pick_true":["Let N_A be the Avogadro constant. Which statement is correct?"],"pick_false":["Let N_A be the Avogadro constant. Which statement is NOT correct?"]},"true":[{"text":"18 g of H₂O contains N_A water molecules.","why":"18 g = 1 mol."},{"text":"1 mol of He contains N_A atoms.","why":"Helium is monatomic."},{"text":"23 g of Na loses N_A electrons when it reacts completely to form Na⁺.","why":"1 mol Na → 1 mol Na⁺ + 1 mol e⁻."},{"text":"32 g of O₂ and O₃ mixture contains 2N_A oxygen atoms.","why":"32 g of O atoms = 2 mol, whatever the mix."}],"false":[{"text":"22.4 L of H₂O at STP contains N_A molecules.","why":"Water is not a gas at STP."},{"text":"1 mol/L NaCl solution contains N_A Na⁺.","why":"No volume given, so the amount is unknown."},{"text":"22.4 L of any gas contains N_A molecules.","why":"Only at STP."},{"text":"1 mol Cl₂ reacting with NaOH transfers 2N_A electrons.","why":"Cl₂ + 2NaOH → NaCl + NaClO + H₂O transfers only N_A."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.5.t001', pg_temp.tid('csca_chem', 1, 5), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.5.t001","topic":"C1.5","level":2,"vars":{"V":{"set":[2,3,4,6]},"T1":{"set":[200,300,400]},"T2":{"set":[300,400,600,800]}},"derived":{"V2":"V*T2/T1"},"constraints":["T2 != T1","nice(V2, 'dec1')"],"variants":[{"stems":["A gas occupies {V} L at {T1} K. At constant pressure it is brought to {T2} K. What is its new volume?"],"answer":"V2","unit":"L","format":"dec1","distractors":[{"expr":"V*T1/T2","why":"V/T constant: V₂ = V₁T₂/T₁."},{"expr":"V","why":"At constant P, V changes with T."},{"expr":"V*(T2-T1)/T1","why":"That is the change, not the new volume."}],"solution":["V₁/T₁ = V₂/T₂.","V₂ = {V} × {T2}/{T1} = {V2} L."]}],"concept":["PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 2 L at 300 K. At constant pressure it is brought to 600 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 L"},{"key":"b","text":"8 L"},{"key":"c","text":"2 L"},{"key":"d","text":"1 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 2 L at 300 K. At constant pressure it is brought to 600 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"4 L"},{"key":"b","text":"8 L"},{"key":"c","text":"2 L"},{"key":"d","text":"1 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 2 × 600/300 = 4 L.

Why not the others:
- **B:** A common slip value — recheck each step.
- **C:** At constant P, V changes with T.
- **D:** V/T constant: V₂ = V₁T₂/T₁.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 6 L at 200 K. At constant pressure it is brought to 400 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 L"},{"key":"b","text":"12 L"},{"key":"c","text":"24 L"},{"key":"d","text":"3 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 6 L at 200 K. At constant pressure it is brought to 400 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"6 L"},{"key":"b","text":"12 L"},{"key":"c","text":"24 L"},{"key":"d","text":"3 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 6 × 400/200 = 12 L.

Why not the others:
- **A:** At constant P, V changes with T.
- **C:** A common slip value — recheck each step.
- **D:** V/T constant: V₂ = V₁T₂/T₁.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 6 L at 400 K. At constant pressure it is brought to 600 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 L"},{"key":"b","text":"3 L"},{"key":"c","text":"9 L"},{"key":"d","text":"4 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 6 L at 400 K. At constant pressure it is brought to 600 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"6 L"},{"key":"b","text":"3 L"},{"key":"c","text":"9 L"},{"key":"d","text":"4 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 6 × 600/400 = 9 L.

Why not the others:
- **A:** At constant P, V changes with T.
- **B:** That is the change, not the new volume.
- **D:** V/T constant: V₂ = V₁T₂/T₁.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 3 L at 200 K. At constant pressure it is brought to 800 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 L"},{"key":"b","text":"9 L"},{"key":"c","text":"12 L"},{"key":"d","text":"24 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 3 L at 200 K. At constant pressure it is brought to 800 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"3 L"},{"key":"b","text":"9 L"},{"key":"c","text":"12 L"},{"key":"d","text":"24 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 3 × 800/200 = 12 L.

Why not the others:
- **A:** At constant P, V changes with T.
- **B:** That is the change, not the new volume.
- **D:** A common slip value — recheck each step.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 4 L at 200 K. At constant pressure it is brought to 800 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 L"},{"key":"b","text":"12 L"},{"key":"c","text":"16 L"},{"key":"d","text":"4 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 4 L at 200 K. At constant pressure it is brought to 800 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"1 L"},{"key":"b","text":"12 L"},{"key":"c","text":"16 L"},{"key":"d","text":"4 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 4 × 800/200 = 16 L.

Why not the others:
- **A:** V/T constant: V₂ = V₁T₂/T₁.
- **B:** That is the change, not the new volume.
- **D:** At constant P, V changes with T.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 2 L at 200 K. At constant pressure it is brought to 800 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 L"},{"key":"b","text":"0.5 L"},{"key":"c","text":"8 L"},{"key":"d","text":"2 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 2 L at 200 K. At constant pressure it is brought to 800 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"6 L"},{"key":"b","text":"0.5 L"},{"key":"c","text":"8 L"},{"key":"d","text":"2 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 2 × 800/200 = 8 L.

Why not the others:
- **A:** That is the change, not the new volume.
- **B:** V/T constant: V₂ = V₁T₂/T₁.
- **D:** At constant P, V changes with T.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 4 L at 400 K. At constant pressure it is brought to 800 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 L"},{"key":"b","text":"16 L"},{"key":"c","text":"2 L"},{"key":"d","text":"8 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 4 L at 400 K. At constant pressure it is brought to 800 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"4 L"},{"key":"b","text":"16 L"},{"key":"c","text":"2 L"},{"key":"d","text":"8 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 4 × 800/400 = 8 L.

Why not the others:
- **A:** At constant P, V changes with T.
- **B:** A common slip value — recheck each step.
- **C:** V/T constant: V₂ = V₁T₂/T₁.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 6 L at 300 K. At constant pressure it is brought to 800 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"32 L"},{"key":"b","text":"10 L"},{"key":"c","text":"6 L"},{"key":"d","text":"16 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 6 L at 300 K. At constant pressure it is brought to 800 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"32 L"},{"key":"b","text":"10 L"},{"key":"c","text":"6 L"},{"key":"d","text":"16 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 6 × 800/300 = 16 L.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** That is the change, not the new volume.
- **C:** At constant P, V changes with T.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 6 L at 200 K. At constant pressure it is brought to 600 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 L"},{"key":"b","text":"18 L"},{"key":"c","text":"2 L"},{"key":"d","text":"6 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 6 L at 200 K. At constant pressure it is brought to 600 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"12 L"},{"key":"b","text":"18 L"},{"key":"c","text":"2 L"},{"key":"d","text":"6 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 6 × 600/200 = 18 L.

Why not the others:
- **A:** That is the change, not the new volume.
- **C:** V/T constant: V₂ = V₁T₂/T₁.
- **D:** At constant P, V changes with T.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 6 L at 300 K. At constant pressure it is brought to 600 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"24 L"},{"key":"b","text":"3 L"},{"key":"c","text":"6 L"},{"key":"d","text":"12 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 6 L at 300 K. At constant pressure it is brought to 600 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"24 L"},{"key":"b","text":"3 L"},{"key":"c","text":"6 L"},{"key":"d","text":"12 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 6 × 600/300 = 12 L.

Why not the others:
- **A:** A common slip value — recheck each step.
- **B:** V/T constant: V₂ = V₁T₂/T₁.
- **C:** At constant P, V changes with T.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 4 L at 300 K. At constant pressure it is brought to 600 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 L"},{"key":"b","text":"4 L"},{"key":"c","text":"16 L"},{"key":"d","text":"8 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 4 L at 300 K. At constant pressure it is brought to 600 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"2 L"},{"key":"b","text":"4 L"},{"key":"c","text":"16 L"},{"key":"d","text":"8 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 4 × 600/300 = 8 L.

Why not the others:
- **A:** V/T constant: V₂ = V₁T₂/T₁.
- **B:** At constant P, V changes with T.
- **C:** A common slip value — recheck each step.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A gas occupies 6 L at 400 K. At constant pressure it is brought to 800 K. What is its new volume?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6 L"},{"key":"b","text":"24 L"},{"key":"c","text":"12 L"},{"key":"d","text":"3 L"}]$j$::jsonb, 'engine:C1.5.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A gas occupies 6 L at 400 K. At constant pressure it is brought to 800 K. What is its new volume?$j$ and x.options = $j$[{"key":"a","text":"6 L"},{"key":"b","text":"24 L"},{"key":"c","text":"12 L"},{"key":"d","text":"3 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V₁/T₁ = V₂/T₂.
V₂ = 6 × 800/400 = 12 L.

Why not the others:
- **A:** At constant P, V changes with T.
- **B:** A common slip value — recheck each step.
- **D:** V/T constant: V₂ = V₁T₂/T₁.

> PV = nRT; same gas: P₁V₁/T₁ = P₂V₂/T₂ (T in K).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.5.t002', pg_temp.tid('csca_chem', 1, 5), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C1.5.t002","topic":"C1.5","level":3,"contexts":[{"f":"O₂","M":32},{"f":"CO₂","M":44},{"f":"N₂","M":28},{"f":"CH₄","M":16},{"f":"NH₃","M":17},{"f":"SO₂","M":64}],"variants":[{"stems":["At the same temperature and pressure, what is the density of {f} relative to H₂?"],"answer":"M/2","format":"auto","distractors":[{"expr":"M","why":"Relative density = M({f}) / M(H₂) = {M}/2."},{"expr":"2/M","why":"Upside down: ρ ∝ M."},{"expr":"M/29","why":"That is relative to AIR (M ≈ 29)."}],"solution":["Same T and P: ρ ∝ M.","ρ({f})/ρ(H₂) = {M}/2 = {=M/2}."]}],"concept":["Same T, P: equal volumes hold equal moles (Avogadro), so density ∝ molar mass."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.5.q001', pg_temp.tid('csca_chem', 1, 5), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C1.5.q001","topic":"C1.5","level":2,"stems":["At the same temperature and pressure, equal volumes of O₂ and CO₂ have the same:"],"options":["number of molecules","mass","density","number of atoms"],"answer":0,"why_wrong":{"1":"32 g vs 44 g per mol.","2":"Density ∝ M: different.","3":"O₂ has 2 atoms, CO₂ has 3."},"explanation":["Avogadro's law: same T, P, V → same number of molecules."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$At the same temperature and pressure, equal volumes of O₂ and CO₂ have the same:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"number of molecules"},{"key":"b","text":"number of atoms"},{"key":"c","text":"density"},{"key":"d","text":"mass"}]$j$::jsonb, 'engine:C1.5.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$At the same temperature and pressure, equal volumes of O₂ and CO₂ have the same:$j$ and x.options = $j$[{"key":"a","text":"number of molecules"},{"key":"b","text":"number of atoms"},{"key":"c","text":"density"},{"key":"d","text":"mass"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Avogadro's law: same T, P, V → same number of molecules.

Why not the others:
- **B:** O₂ has 2 atoms, CO₂ has 3.
- **C:** Density ∝ M: different.
- **D:** 32 g vs 44 g per mol.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p001', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p001","topic":"C2.1","level":2,"stems":{"pick_true":["Which statement about common substances is correct?"],"pick_false":["Which statement about common substances is NOT correct?"]},"true":[{"text":"Concentrated H₂SO₄ can dry Cl₂ gas.","why":"It is a drying agent and does not react with Cl₂."},{"text":"Na₂O₂ can supply O₂ in breathing masks.","why":"2Na₂O₂ + 2CO₂ → 2Na₂CO₃ + O₂."},{"text":"Al reacts with both HCl and NaOH solution.","why":"Al is amphoteric in behaviour."},{"text":"Fe³⁺ turns KSCN solution blood-red.","why":"Classic test for Fe³⁺."},{"text":"NaHCO₃ decomposes on heating to give CO₂.","why":"2NaHCO₃ → Na₂CO₃ + H₂O + CO₂."}],"false":[{"text":"Concentrated H₂SO₄ can dry NH₃ gas.","why":"NH₃ is basic and reacts with H₂SO₄."},{"text":"Iron does not react with dilute hydrochloric acid.","why":"Fe + 2HCl → FeCl₂ + H₂."},{"text":"Cu reacts with dilute H₂SO₄ to give H₂.","why":"Cu is below H in the activity series."},{"text":"Na₂CO₃ decomposes easily on heating.","why":"Na₂CO₃ is stable; NaHCO₃ decomposes."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.q001', pg_temp.tid('csca_chem', 2, 1), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C2.1.q001","topic":"C2.1","level":1,"stems":["Which oxide is amphoteric?"],"options":["Al₂O₃","Na₂O","CO₂","MgO"],"answer":0,"why_wrong":{"1":"Na₂O is a basic oxide.","2":"CO₂ is an acidic oxide.","3":"MgO is basic."},"explanation":["Al₂O₃ reacts with both acids and strong bases."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which oxide is amphoteric?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"MgO"},{"key":"b","text":"Na₂O"},{"key":"c","text":"CO₂"},{"key":"d","text":"Al₂O₃"}]$j$::jsonb, 'engine:C2.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which oxide is amphoteric?$j$ and x.options = $j$[{"key":"a","text":"MgO"},{"key":"b","text":"Na₂O"},{"key":"c","text":"CO₂"},{"key":"d","text":"Al₂O₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Al₂O₃ reacts with both acids and strong bases.

Why not the others:
- **A:** MgO is basic.
- **B:** Na₂O is a basic oxide.
- **C:** CO₂ is an acidic oxide.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.q002', pg_temp.tid('csca_chem', 2, 1), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.1.q002","topic":"C2.1","level":2,"stems":["Iron burns in chlorine. The product is:"],"options":["FeCl₃","FeCl₂","Fe₃O₄","FeO"],"answer":0,"why_wrong":{"1":"Cl₂ is a strong oxidant: Fe goes to +3.","2":"That is iron burning in O₂.","3":"No oxygen involved."},"explanation":["2Fe + 3Cl₂ → 2FeCl₃ (Fe + 2HCl gives FeCl₂)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.q001', pg_temp.tid('csca_chem', 2, 2), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C2.2.q001","topic":"C2.2","level":1,"stems":["Which compound makes bromine water lose its colour by an ADDITION reaction?"],"options":["ethene (C₂H₄)","methane (CH₄)","benzene","ethanol"],"answer":0,"why_wrong":{"1":"Alkanes do not add Br₂ (no C=C).","2":"Benzene extracts Br₂ but does not add it.","3":"Ethanol has no C=C."},"explanation":["C=C adds Br₂: CH₂=CH₂ + Br₂ → CH₂Br–CH₂Br."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which compound makes bromine water lose its colour by an ADDITION reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"benzene"},{"key":"b","text":"ethanol"},{"key":"c","text":"methane (CH₄)"},{"key":"d","text":"ethene (C₂H₄)"}]$j$::jsonb, 'engine:C2.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which compound makes bromine water lose its colour by an ADDITION reaction?$j$ and x.options = $j$[{"key":"a","text":"benzene"},{"key":"b","text":"ethanol"},{"key":"c","text":"methane (CH₄)"},{"key":"d","text":"ethene (C₂H₄)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$C=C adds Br₂: CH₂=CH₂ + Br₂ → CH₂Br–CH₂Br.

Why not the others:
- **A:** Benzene extracts Br₂ but does not add it.
- **B:** Ethanol has no C=C.
- **C:** Alkanes do not add Br₂ (no C=C).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.q002', pg_temp.tid('csca_chem', 2, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.2.q002","topic":"C2.2","level":2,"stems":["How many structural isomers does C₄H₁₀ have?"],"options":["2","1","3","4"],"answer":0,"why_wrong":{"1":"Butane AND 2-methylpropane.","2":"Only two chains are possible for 4 C.","3":"C₅H₁₂ has 3."},"explanation":["n-butane and isobutane (2-methylpropane)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.p001', pg_temp.tid('csca_chem', 2, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.2.p001","topic":"C2.2","level":2,"stems":{"pick_true":["Which statement about organic compounds is correct?"],"pick_false":["Which statement about organic compounds is NOT correct?"]},"true":[{"text":"Ethanol reacts with sodium to give H₂.","why":"The –OH hydrogen is replaced."},{"text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester.","why":"Esterification."},{"text":"Methane reacts with Cl₂ in light by substitution.","why":"CH₄ + Cl₂ → CH₃Cl + HCl."},{"text":"Ethene can be polymerised to polyethylene.","why":"Addition polymerisation."}],"false":[{"text":"Benzene decolourises acidic KMnO₄.","why":"Benzene's ring is stable to KMnO₄."},{"text":"Methane decolourises bromine water by addition.","why":"Alkanes have no C=C."},{"text":"Ethanol is a strong electrolyte.","why":"Ethanol is a non-electrolyte."},{"text":"Glucose and sucrose are isomers.","why":"C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Methane decolourises bromine water by addition."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Methane decolourises bromine water by addition."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Alkanes have no C=C.

Why not the others:
- **A:** True: The –OH hydrogen is replaced.
- **B:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: Addition polymerisation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Ethanol reacts with sodium to give H₂."},{"key":"c","text":"Glucose and sucrose are isomers."},{"key":"d","text":"Benzene decolourises acidic KMnO₄."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Ethanol reacts with sodium to give H₂."},{"key":"c","text":"Glucose and sucrose are isomers."},{"key":"d","text":"Benzene decolourises acidic KMnO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: The –OH hydrogen is replaced.

Why not the others:
- **A:** False: Ethanol is a non-electrolyte.
- **C:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.
- **D:** False: Benzene's ring is stable to KMnO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene decolourises acidic KMnO₄."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Benzene decolourises acidic KMnO₄."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Esterification.

Why not the others:
- **A:** False: Benzene's ring is stable to KMnO₄.
- **C:** False: Ethanol is a non-electrolyte.
- **D:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Glucose and sucrose are isomers."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Glucose and sucrose are isomers."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.

Why not the others:
- **A:** True: Addition polymerisation.
- **C:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: The –OH hydrogen is replaced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Benzene decolourises acidic KMnO₄."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Benzene decolourises acidic KMnO₄."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Addition polymerisation.

Why not the others:
- **B:** False: Benzene's ring is stable to KMnO₄.
- **C:** False: Ethanol is a non-electrolyte.
- **D:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Benzene decolourises acidic KMnO₄."},{"key":"c","text":"Methane decolourises bromine water by addition."},{"key":"d","text":"Methane reacts with Cl₂ in light by substitution."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Benzene decolourises acidic KMnO₄."},{"key":"c","text":"Methane decolourises bromine water by addition."},{"key":"d","text":"Methane reacts with Cl₂ in light by substitution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: CH₄ + Cl₂ → CH₃Cl + HCl.

Why not the others:
- **A:** False: Ethanol is a non-electrolyte.
- **B:** False: Benzene's ring is stable to KMnO₄.
- **C:** False: Alkanes have no C=C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Benzene decolourises acidic KMnO₄."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Benzene decolourises acidic KMnO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: The –OH hydrogen is replaced.

Why not the others:
- **B:** False: Alkanes have no C=C.
- **C:** False: Ethanol is a non-electrolyte.
- **D:** False: Benzene's ring is stable to KMnO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Alkanes have no C=C.

Why not the others:
- **A:** True: Esterification.
- **C:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: Addition polymerisation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ethanol is a non-electrolyte.

Why not the others:
- **A:** True: Addition polymerisation.
- **B:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: The –OH hydrogen is replaced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Methane decolourises bromine water by addition."},{"key":"b","text":"Ethanol is a strong electrolyte."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Methane decolourises bromine water by addition."},{"key":"b","text":"Ethanol is a strong electrolyte."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Esterification.

Why not the others:
- **A:** False: Alkanes have no C=C.
- **B:** False: Ethanol is a non-electrolyte.
- **C:** False: Benzene's ring is stable to KMnO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Benzene decolourises acidic KMnO₄."},{"key":"c","text":"Ethene can be polymerised to polyethylene."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Benzene decolourises acidic KMnO₄."},{"key":"c","text":"Ethene can be polymerised to polyethylene."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Addition polymerisation.

Why not the others:
- **A:** False: Ethanol is a non-electrolyte.
- **B:** False: Benzene's ring is stable to KMnO₄.
- **D:** False: Alkanes have no C=C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Alkanes have no C=C.

Why not the others:
- **A:** True: Esterification.
- **C:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: The –OH hydrogen is replaced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Ethanol is a strong electrolyte."},{"key":"c","text":"Glucose and sucrose are isomers."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Ethanol is a strong electrolyte."},{"key":"c","text":"Glucose and sucrose are isomers."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: The –OH hydrogen is replaced.

Why not the others:
- **B:** False: Ethanol is a non-electrolyte.
- **C:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.
- **D:** False: Alkanes have no C=C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glucose and sucrose are isomers."},{"key":"b","text":"Ethene can be polymerised to polyethylene."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Glucose and sucrose are isomers."},{"key":"b","text":"Ethene can be polymerised to polyethylene."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.

Why not the others:
- **B:** True: Addition polymerisation.
- **C:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: Esterification.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Benzene decolourises acidic KMnO₄."},{"key":"c","text":"Glucose and sucrose are isomers."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Benzene decolourises acidic KMnO₄."},{"key":"c","text":"Glucose and sucrose are isomers."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Addition polymerisation.

Why not the others:
- **B:** False: Benzene's ring is stable to KMnO₄.
- **C:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.
- **D:** False: Alkanes have no C=C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glucose and sucrose are isomers."},{"key":"b","text":"Ethanol reacts with sodium to give H₂."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Glucose and sucrose are isomers."},{"key":"b","text":"Ethanol reacts with sodium to give H₂."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: The –OH hydrogen is replaced.

Why not the others:
- **A:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.
- **C:** False: Benzene's ring is stable to KMnO₄.
- **D:** False: Alkanes have no C=C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Methane decolourises bromine water by addition."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Methane decolourises bromine water by addition."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Esterification.

Why not the others:
- **A:** False: Ethanol is a non-electrolyte.
- **C:** False: Alkanes have no C=C.
- **D:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Ethanol reacts with sodium to give H₂."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Ethanol reacts with sodium to give H₂."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Benzene's ring is stable to KMnO₄.

Why not the others:
- **A:** True: Addition polymerisation.
- **B:** True: The –OH hydrogen is replaced.
- **D:** True: Esterification.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Esterification.

Why not the others:
- **B:** False: Alkanes have no C=C.
- **C:** False: Benzene's ring is stable to KMnO₄.
- **D:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"b","text":"Ethanol is a strong electrolyte."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"b","text":"Ethanol is a strong electrolyte."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Ethanol is a non-electrolyte.

Why not the others:
- **A:** True: Esterification.
- **C:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: Addition polymerisation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Ethene can be polymerised to polyethylene."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol is a strong electrolyte."},{"key":"b","text":"Methane decolourises bromine water by addition."},{"key":"c","text":"Ethene can be polymerised to polyethylene."},{"key":"d","text":"Glucose and sucrose are isomers."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Addition polymerisation.

Why not the others:
- **A:** False: Ethanol is a non-electrolyte.
- **B:** False: Alkanes have no C=C.
- **D:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Glucose and sucrose are isomers."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Glucose and sucrose are isomers."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.

Why not the others:
- **A:** True: The –OH hydrogen is replaced.
- **B:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: Esterification.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Methane decolourises bromine water by addition."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Methane decolourises bromine water by addition."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Alkanes have no C=C.

Why not the others:
- **A:** True: Addition polymerisation.
- **B:** True: Esterification.
- **D:** True: The –OH hydrogen is replaced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glucose and sucrose are isomers."},{"key":"b","text":"Ethanol is a strong electrolyte."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Benzene decolourises acidic KMnO₄."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Glucose and sucrose are isomers."},{"key":"b","text":"Ethanol is a strong electrolyte."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Benzene decolourises acidic KMnO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: CH₄ + Cl₂ → CH₃Cl + HCl.

Why not the others:
- **A:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.
- **B:** False: Ethanol is a non-electrolyte.
- **D:** False: Benzene's ring is stable to KMnO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Glucose and sucrose are isomers."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Glucose and sucrose are isomers."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Benzene decolourises acidic KMnO₄."},{"key":"d","text":"Methane decolourises bromine water by addition."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: CH₄ + Cl₂ → CH₃Cl + HCl.

Why not the others:
- **A:** False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.
- **C:** False: Benzene's ring is stable to KMnO₄.
- **D:** False: Alkanes have no C=C.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene decolourises acidic KMnO₄."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Benzene decolourises acidic KMnO₄."},{"key":"b","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"c","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Benzene's ring is stable to KMnO₄.

Why not the others:
- **B:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **C:** True: Esterification.
- **D:** True: The –OH hydrogen is replaced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene decolourises acidic KMnO₄."},{"key":"b","text":"Ethene can be polymerised to polyethylene."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Benzene decolourises acidic KMnO₄."},{"key":"b","text":"Ethene can be polymerised to polyethylene."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethanol reacts with sodium to give H₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Benzene's ring is stable to KMnO₄.

Why not the others:
- **B:** True: Addition polymerisation.
- **C:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: The –OH hydrogen is replaced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Benzene decolourises acidic KMnO₄."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Benzene decolourises acidic KMnO₄."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Methane reacts with Cl₂ in light by substitution."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Benzene's ring is stable to KMnO₄.

Why not the others:
- **B:** True: Esterification.
- **C:** True: CH₄ + Cl₂ → CH₃Cl + HCl.
- **D:** True: Addition polymerisation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Glucose and sucrose are isomers."},{"key":"c","text":"Ethanol reacts with sodium to give H₂."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ethene can be polymerised to polyethylene."},{"key":"b","text":"Glucose and sucrose are isomers."},{"key":"c","text":"Ethanol reacts with sodium to give H₂."},{"key":"d","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: C₆H₁₂O₆ vs C₁₂H₂₂O₁₁: different formulas.

Why not the others:
- **A:** True: Addition polymerisation.
- **C:** True: The –OH hydrogen is replaced.
- **D:** True: Esterification.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about organic compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb, 'engine:C2.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about organic compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Ethanol reacts with sodium to give H₂."},{"key":"b","text":"Acetic acid reacts with ethanol (conc. H₂SO₄, heat) to form an ester."},{"key":"c","text":"Ethanol is a strong electrolyte."},{"key":"d","text":"Ethene can be polymerised to polyethylene."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ethanol is a non-electrolyte.

Why not the others:
- **A:** True: The –OH hydrogen is replaced.
- **B:** True: Esterification.
- **D:** True: Addition polymerisation.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.3.q001', pg_temp.tid('csca_chem', 2, 3), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C2.3.q001","topic":"C2.3","level":1,"stems":["In 2Na + Cl₂ → 2NaCl, the oxidising agent is:"],"options":["Cl₂","Na","NaCl","none (not redox)"],"answer":0,"why_wrong":{"1":"Na loses electrons: it is the reducing agent.","2":"NaCl is the product.","3":"Oxidation numbers change: it is redox."},"explanation":["Cl goes 0 → −1 (gains e⁻): Cl₂ is reduced, so it is the oxidising agent."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.3.t001', pg_temp.tid('csca_chem', 2, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C2.3.t001","topic":"C2.3","level":2,"vars":{"n":{"set":[0.5,1,2,3]}},"variants":[{"stems":["In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when {n} mol of Cu reacts?"],"answer":"2*n","unit":"mol","format":"auto","distractors":[{"expr":"n","why":"Each Cu atom loses 2 electrons (0 → +2)."},{"expr":"4*n","why":"Count from one side only: Cu gives 2 e⁻ per atom."},{"expr":"n/2","why":"Cu → Cu²⁺ is 2 e⁻ each."}],"solution":["Cu: 0 → +2, 2 e⁻ per Cu.","{n} mol Cu → {=2*n} mol e⁻ (taken by 2 × {n} mol Fe³⁺)."]},{"stems":["In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when {n} mol of Cl₂ forms?"],"answer":"2*n","unit":"mol","format":"auto","distractors":[{"expr":"4*n","why":"Only 2 of the 4 Cl⁻ are oxidised; the other 2 stay as Cl⁻ in MnCl₂."},{"expr":"n","why":"Each Cl₂ needs 2 Cl⁻ each losing 1 e⁻."},{"expr":"8*n","why":"Mn: +4 → +2 is 2 e⁻ per Cl₂."}],"solution":["2Cl⁻ → Cl₂ + 2e⁻ (Mn +4 → +2 takes them).","{n} mol Cl₂ ↔ {=2*n} mol e⁻."]}],"concept":["Electrons lost by the reducing agent = electrons gained by the oxidising agent."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when 1 mol of Cu reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"1 mol"},{"key":"d","text":"0.5 mol"}]$j$::jsonb, 'engine:C2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when 1 mol of Cu reacts?$j$ and x.options = $j$[{"key":"a","text":"4 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"1 mol"},{"key":"d","text":"0.5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Cu: 0 → +2, 2 e⁻ per Cu.
1 mol Cu → 2 mol e⁻ (taken by 2 × 1 mol Fe³⁺).

Why not the others:
- **A:** Count from one side only: Cu gives 2 e⁻ per atom.
- **C:** Each Cu atom loses 2 electrons (0 → +2).
- **D:** Cu → Cu²⁺ is 2 e⁻ each.

> Electrons lost by the reducing agent = electrons gained by the oxidising agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when 3 mol of Cu reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 mol"},{"key":"b","text":"6 mol"},{"key":"c","text":"3 mol"},{"key":"d","text":"1.5 mol"}]$j$::jsonb, 'engine:C2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when 3 mol of Cu reacts?$j$ and x.options = $j$[{"key":"a","text":"12 mol"},{"key":"b","text":"6 mol"},{"key":"c","text":"3 mol"},{"key":"d","text":"1.5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Cu: 0 → +2, 2 e⁻ per Cu.
3 mol Cu → 6 mol e⁻ (taken by 2 × 3 mol Fe³⁺).

Why not the others:
- **A:** Count from one side only: Cu gives 2 e⁻ per atom.
- **C:** Each Cu atom loses 2 electrons (0 → +2).
- **D:** Cu → Cu²⁺ is 2 e⁻ each.

> Electrons lost by the reducing agent = electrons gained by the oxidising agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when 0.5 mol of Cu reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.5 mol"},{"key":"b","text":"1 mol"},{"key":"c","text":"2 mol"},{"key":"d","text":"0.25 mol"}]$j$::jsonb, 'engine:C2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when 0.5 mol of Cu reacts?$j$ and x.options = $j$[{"key":"a","text":"0.5 mol"},{"key":"b","text":"1 mol"},{"key":"c","text":"2 mol"},{"key":"d","text":"0.25 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Cu: 0 → +2, 2 e⁻ per Cu.
0.5 mol Cu → 1 mol e⁻ (taken by 2 × 0.5 mol Fe³⁺).

Why not the others:
- **A:** Each Cu atom loses 2 electrons (0 → +2).
- **C:** Count from one side only: Cu gives 2 e⁻ per atom.
- **D:** Cu → Cu²⁺ is 2 e⁻ each.

> Electrons lost by the reducing agent = electrons gained by the oxidising agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when 2 mol of Cl₂ forms?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4 mol"},{"key":"b","text":"8 mol"},{"key":"c","text":"16 mol"},{"key":"d","text":"2 mol"}]$j$::jsonb, 'engine:C2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when 2 mol of Cl₂ forms?$j$ and x.options = $j$[{"key":"a","text":"4 mol"},{"key":"b","text":"8 mol"},{"key":"c","text":"16 mol"},{"key":"d","text":"2 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$2Cl⁻ → Cl₂ + 2e⁻ (Mn +4 → +2 takes them).
2 mol Cl₂ ↔ 4 mol e⁻.

Why not the others:
- **B:** Only 2 of the 4 Cl⁻ are oxidised; the other 2 stay as Cl⁻ in MnCl₂.
- **C:** Mn: +4 → +2 is 2 e⁻ per Cl₂.
- **D:** Each Cl₂ needs 2 Cl⁻ each losing 1 e⁻.

> Electrons lost by the reducing agent = electrons gained by the oxidising agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when 1 mol of Cl₂ forms?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"2 mol"},{"key":"d","text":"8 mol"}]$j$::jsonb, 'engine:C2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when 1 mol of Cl₂ forms?$j$ and x.options = $j$[{"key":"a","text":"1 mol"},{"key":"b","text":"4 mol"},{"key":"c","text":"2 mol"},{"key":"d","text":"8 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$2Cl⁻ → Cl₂ + 2e⁻ (Mn +4 → +2 takes them).
1 mol Cl₂ ↔ 2 mol e⁻.

Why not the others:
- **A:** Each Cl₂ needs 2 Cl⁻ each losing 1 e⁻.
- **B:** Only 2 of the 4 Cl⁻ are oxidised; the other 2 stay as Cl⁻ in MnCl₂.
- **D:** Mn: +4 → +2 is 2 e⁻ per Cl₂.

> Electrons lost by the reducing agent = electrons gained by the oxidising agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when 3 mol of Cl₂ forms?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 mol"},{"key":"b","text":"6 mol"},{"key":"c","text":"24 mol"},{"key":"d","text":"12 mol"}]$j$::jsonb, 'engine:C2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when 3 mol of Cl₂ forms?$j$ and x.options = $j$[{"key":"a","text":"3 mol"},{"key":"b","text":"6 mol"},{"key":"c","text":"24 mol"},{"key":"d","text":"12 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2Cl⁻ → Cl₂ + 2e⁻ (Mn +4 → +2 takes them).
3 mol Cl₂ ↔ 6 mol e⁻.

Why not the others:
- **A:** Each Cl₂ needs 2 Cl⁻ each losing 1 e⁻.
- **C:** Mn: +4 → +2 is 2 e⁻ per Cl₂.
- **D:** Only 2 of the 4 Cl⁻ are oxidised; the other 2 stay as Cl⁻ in MnCl₂.

> Electrons lost by the reducing agent = electrons gained by the oxidising agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when 0.5 mol of Cl₂ forms?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"1 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"4 mol"}]$j$::jsonb, 'engine:C2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In MnO₂ + 4HCl(conc) → MnCl₂ + Cl₂↑ + 2H₂O, how many moles of electrons are transferred when 0.5 mol of Cl₂ forms?$j$ and x.options = $j$[{"key":"a","text":"2 mol"},{"key":"b","text":"1 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"4 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$2Cl⁻ → Cl₂ + 2e⁻ (Mn +4 → +2 takes them).
0.5 mol Cl₂ ↔ 1 mol e⁻.

Why not the others:
- **A:** Only 2 of the 4 Cl⁻ are oxidised; the other 2 stay as Cl⁻ in MnCl₂.
- **C:** Each Cl₂ needs 2 Cl⁻ each losing 1 e⁻.
- **D:** Mn: +4 → +2 is 2 e⁻ per Cl₂.

> Electrons lost by the reducing agent = electrons gained by the oxidising agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when 2 mol of Cu reacts?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"1 mol"},{"key":"d","text":"4 mol"}]$j$::jsonb, 'engine:C2.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In 2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺, how many moles of electrons are transferred when 2 mol of Cu reacts?$j$ and x.options = $j$[{"key":"a","text":"8 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"1 mol"},{"key":"d","text":"4 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Cu: 0 → +2, 2 e⁻ per Cu.
2 mol Cu → 4 mol e⁻ (taken by 2 × 2 mol Fe³⁺).

Why not the others:
- **A:** Count from one side only: Cu gives 2 e⁻ per atom.
- **B:** Each Cu atom loses 2 electrons (0 → +2).
- **C:** Cu → Cu²⁺ is 2 e⁻ each.

> Electrons lost by the reducing agent = electrons gained by the oxidising agent.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.3.q002', pg_temp.tid('csca_chem', 2, 3), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.3.q002","topic":"C2.3","level":2,"stems":["Which reaction is NOT a redox reaction?"],"options":["CaCO₃ → CaO + CO₂","Zn + H₂SO₄ → ZnSO₄ + H₂","2H₂O₂ → 2H₂O + O₂","Cl₂ + H₂O → HCl + HClO"],"answer":0,"why_wrong":{"1":"Zn 0 → +2, H +1 → 0.","2":"O −1 → −2 and 0.","3":"Cl 0 → −1 and +1."},"explanation":["No oxidation number changes in CaCO₃ decomposition."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.4.p001', pg_temp.tid('csca_chem', 2, 4), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.4.p001","topic":"C2.4","level":3,"stems":{"pick_true":["Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?"],"pick_false":[]},"true":[{"text":"Na⁺, K⁺, Cl⁻, NO₃⁻","why":"No precipitate, gas, or weak electrolyte forms, and all are colourless."}],"false":[{"text":"Na⁺, K⁺, CO₃²⁻, Cl⁻","why":"CO₃²⁻ + 2H⁺ → CO₂ + H₂O."},{"text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻","why":"BaSO₄ precipitates."},{"text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻","why":"Cu²⁺ is blue (not colourless)."},{"text":"Na⁺, NH₄⁺, OH⁻, Cl⁻","why":"OH⁻ reacts with H⁺ (and NH₄⁺)."},{"text":"Fe²⁺, H⁺, NO₃⁻, Na⁺","why":"H⁺ + NO₃⁻ oxidises Fe²⁺."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"b","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"c","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"b","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"c","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **A:** False: H⁺ + NO₃⁻ oxidises Fe²⁺.
- **B:** False: CO₃²⁻ + 2H⁺ → CO₂ + H₂O.
- **D:** False: BaSO₄ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"d","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"d","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **A:** False: BaSO₄ precipitates.
- **C:** False: H⁺ + NO₃⁻ oxidises Fe²⁺.
- **D:** False: OH⁻ reacts with H⁺ (and NH₄⁺).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"b","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"b","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **A:** False: H⁺ + NO₃⁻ oxidises Fe²⁺.
- **B:** False: Cu²⁺ is blue (not colourless).
- **D:** False: BaSO₄ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"b","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"c","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"},{"key":"d","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"b","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"c","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"},{"key":"d","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **A:** False: CO₃²⁻ + 2H⁺ → CO₂ + H₂O.
- **B:** False: H⁺ + NO₃⁻ oxidises Fe²⁺.
- **C:** False: OH⁻ reacts with H⁺ (and NH₄⁺).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"c","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"c","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **B:** False: H⁺ + NO₃⁻ oxidises Fe²⁺.
- **C:** False: Cu²⁺ is blue (not colourless).
- **D:** False: OH⁻ reacts with H⁺ (and NH₄⁺).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"b","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"b","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **A:** False: CO₃²⁻ + 2H⁺ → CO₂ + H₂O.
- **B:** False: BaSO₄ precipitates.
- **D:** False: Cu²⁺ is blue (not colourless).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"b","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"d","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"b","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"d","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **A:** False: CO₃²⁻ + 2H⁺ → CO₂ + H₂O.
- **C:** False: BaSO₄ precipitates.
- **D:** False: OH⁻ reacts with H⁺ (and NH₄⁺).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"c","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"d","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Fe²⁺, H⁺, NO₃⁻, Na⁺"},{"key":"c","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"d","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **B:** False: H⁺ + NO₃⁻ oxidises Fe²⁺.
- **C:** False: CO₃²⁻ + 2H⁺ → CO₂ + H₂O.
- **D:** False: Cu²⁺ is blue (not colourless).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"},{"key":"b","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"d","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"},{"key":"b","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, K⁺, CO₃²⁻, Cl⁻"},{"key":"d","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **A:** False: OH⁻ reacts with H⁺ (and NH₄⁺).
- **C:** False: CO₃²⁻ + 2H⁺ → CO₂ + H₂O.
- **D:** False: Cu²⁺ is blue (not colourless).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"},{"key":"d","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a colourless, strongly ACIDIC solution?$j$ and x.options = $j$[{"key":"a","text":"Ba²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"Cu²⁺, Na⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"Na⁺, NH₄⁺, OH⁻, Cl⁻"},{"key":"d","text":"Na⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: No precipitate, gas, or weak electrolyte forms, and all are colourless.

Why not the others:
- **A:** False: BaSO₄ precipitates.
- **B:** False: Cu²⁺ is blue (not colourless).
- **C:** False: OH⁻ reacts with H⁺ (and NH₄⁺).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.4.q001', pg_temp.tid('csca_chem', 2, 4), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C2.4.q001","topic":"C2.4","level":1,"stems":["Which ionic equation is correct?"],"options":["H⁺ + OH⁻ → H₂O (HCl + NaOH)","CaCO₃ + 2H⁺ → Ca²⁺ + H₂CO₃","Fe + 2H⁺ → Fe³⁺ + H₂","Cu + 2H⁺ → Cu²⁺ + H₂"],"answer":0,"why_wrong":{"1":"H₂CO₃ breaks into CO₂ + H₂O.","2":"Fe with dilute acid gives Fe²⁺.","3":"Cu does not react with dilute non-oxidising acids."},"explanation":["Strong acid + strong base → H⁺ + OH⁻ → H₂O."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.4.q002', pg_temp.tid('csca_chem', 2, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.4.q002","topic":"C2.4","level":2,"stems":["To test for Cl⁻ in a solution, add:"],"options":["dilute HNO₃ then AgNO₃ (white precipitate)","BaCl₂ (white precipitate)","NaOH (white precipitate)","KSCN (red colour)"],"answer":0,"why_wrong":{"1":"BaCl₂ adds Cl⁻ itself and tests SO₄²⁻.","2":"NaOH tests metal ions such as Mg²⁺.","3":"KSCN tests Fe³⁺."},"explanation":["AgCl is white and insoluble in HNO₃."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$To test for Cl⁻ in a solution, add:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"dilute HNO₃ then AgNO₃ (white precipitate)"},{"key":"b","text":"NaOH (white precipitate)"},{"key":"c","text":"BaCl₂ (white precipitate)"},{"key":"d","text":"KSCN (red colour)"}]$j$::jsonb, 'engine:C2.4.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$To test for Cl⁻ in a solution, add:$j$ and x.options = $j$[{"key":"a","text":"dilute HNO₃ then AgNO₃ (white precipitate)"},{"key":"b","text":"NaOH (white precipitate)"},{"key":"c","text":"BaCl₂ (white precipitate)"},{"key":"d","text":"KSCN (red colour)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$AgCl is white and insoluble in HNO₃.

Why not the others:
- **B:** NaOH tests metal ions such as Mg²⁺.
- **C:** BaCl₂ adds Cl⁻ itself and tests SO₄²⁻.
- **D:** KSCN tests Fe³⁺.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.1.t001', pg_temp.tid('csca_chem', 3, 1), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C3.1.t001","topic":"C3.1","level":1,"contexts":[{"s":"Na","Z":11,"A":23},{"s":"Cl","Z":17,"A":35},{"s":"Mg","Z":12,"A":24},{"s":"Al","Z":13,"A":27},{"s":"O","Z":8,"A":16},{"s":"S","Z":16,"A":32},{"s":"K","Z":19,"A":39}],"variants":[{"stems":["How many neutrons are in an atom of $^{{A}}_{{Z}}${s}?"],"answer":"A-Z","format":"int","distractors":[{"expr":"A","why":"A is protons + neutrons."},{"expr":"Z","why":"Z is the number of protons."},{"expr":"A+Z","why":"N = A − Z."}],"solution":["N = A − Z = {A} − {Z} = {=A-Z}."]}],"concept":["Mass number A = protons + neutrons; atomic number Z = protons = electrons (neutral atom)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.1.p001', pg_temp.tid('csca_chem', 3, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.1.p001","topic":"C3.1","level":2,"stems":{"pick_true":["Which statement about the periodic table is correct?"],"pick_false":["Which statement about the periodic table is NOT correct?"]},"true":[{"text":"Across period 3 from Na to Cl, atomic radius decreases.","why":"More protons pull the same shell in."},{"text":"Down group 1, metallic character increases.","why":"Outer electron farther away, lost more easily."},{"text":"HF is the most stable of HF, HCl, HBr, HI.","why":"F is the most non-metallic."},{"text":"Na⁺ and Ne have the same electron arrangement.","why":"Both 2, 8."},{"text":"HClO₄ is a stronger acid than H₂SO₄.","why":"Cl is more non-metallic than S."}],"false":[{"text":"Across a period, metallic character increases.","why":"It decreases left to right."},{"text":"Mg is more reactive than Na.","why":"Na is more metallic (left of Mg)."},{"text":"Cl⁻ has a smaller radius than Cl.","why":"Gaining an electron makes the ion bigger."},{"text":"Group number equals the number of electron shells.","why":"Period number = number of shells."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Mg is more reactive than Na."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"HClO₄ is a stronger acid than H₂SO₄."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Mg is more reactive than Na."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"HClO₄ is a stronger acid than H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Cl is more non-metallic than S.

Why not the others:
- **A:** False: Na is more metallic (left of Mg).
- **B:** False: It decreases left to right.
- **C:** False: Period number = number of shells.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"b","text":"Down group 1, metallic character increases."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"HClO₄ is a stronger acid than H₂SO₄."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"b","text":"Down group 1, metallic character increases."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"HClO₄ is a stronger acid than H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Period number = number of shells.

Why not the others:
- **A:** True: More protons pull the same shell in.
- **B:** True: Outer electron farther away, lost more easily.
- **D:** True: Cl is more non-metallic than S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Down group 1, metallic character increases."},{"key":"b","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Group number equals the number of electron shells."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Down group 1, metallic character increases."},{"key":"b","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Group number equals the number of electron shells."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Period number = number of shells.

Why not the others:
- **A:** True: Outer electron farther away, lost more easily.
- **B:** True: Both 2, 8.
- **C:** True: F is the most non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"c","text":"Across a period, metallic character increases."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"c","text":"Across a period, metallic character increases."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It decreases left to right.

Why not the others:
- **A:** True: Cl is more non-metallic than S.
- **B:** True: F is the most non-metallic.
- **D:** True: Outer electron farther away, lost more easily.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"Group number equals the number of electron shells."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"Group number equals the number of electron shells."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Period number = number of shells.

Why not the others:
- **A:** True: Cl is more non-metallic than S.
- **C:** True: F is the most non-metallic.
- **D:** True: Outer electron farther away, lost more easily.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"b","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"c","text":"Down group 1, metallic character increases."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"b","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"c","text":"Down group 1, metallic character increases."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Gaining an electron makes the ion bigger.

Why not the others:
- **A:** True: More protons pull the same shell in.
- **B:** True: F is the most non-metallic.
- **C:** True: Outer electron farther away, lost more easily.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"c","text":"Cl⁻ has a smaller radius than Cl."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"c","text":"Cl⁻ has a smaller radius than Cl."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Gaining an electron makes the ion bigger.

Why not the others:
- **A:** True: Cl is more non-metallic than S.
- **B:** True: F is the most non-metallic.
- **D:** True: Outer electron farther away, lost more easily.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Down group 1, metallic character increases."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Cl⁻ has a smaller radius than Cl."},{"key":"d","text":"Na⁺ and Ne have the same electron arrangement."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Down group 1, metallic character increases."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Cl⁻ has a smaller radius than Cl."},{"key":"d","text":"Na⁺ and Ne have the same electron arrangement."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Gaining an electron makes the ion bigger.

Why not the others:
- **A:** True: Outer electron farther away, lost more easily.
- **B:** True: More protons pull the same shell in.
- **D:** True: Both 2, 8.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Across a period, metallic character increases."},{"key":"b","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"c","text":"Mg is more reactive than Na."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Across a period, metallic character increases."},{"key":"b","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"c","text":"Mg is more reactive than Na."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Both 2, 8.

Why not the others:
- **A:** False: It decreases left to right.
- **C:** False: Na is more metallic (left of Mg).
- **D:** False: Gaining an electron makes the ion bigger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Group number equals the number of electron shells."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Mg is more reactive than Na."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Group number equals the number of electron shells."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Mg is more reactive than Na."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More protons pull the same shell in.

Why not the others:
- **A:** False: Period number = number of shells.
- **C:** False: Na is more metallic (left of Mg).
- **D:** False: Gaining an electron makes the ion bigger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"Across a period, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"Across a period, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Cl is more non-metallic than S.

Why not the others:
- **A:** False: Gaining an electron makes the ion bigger.
- **C:** False: Period number = number of shells.
- **D:** False: It decreases left to right.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"b","text":"Group number equals the number of electron shells."},{"key":"c","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"d","text":"HClO₄ is a stronger acid than H₂SO₄."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"b","text":"Group number equals the number of electron shells."},{"key":"c","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"d","text":"HClO₄ is a stronger acid than H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Period number = number of shells.

Why not the others:
- **A:** True: F is the most non-metallic.
- **C:** True: Both 2, 8.
- **D:** True: Cl is more non-metallic than S.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Mg is more reactive than Na."},{"key":"b","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"c","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Mg is more reactive than Na."},{"key":"b","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"c","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na is more metallic (left of Mg).

Why not the others:
- **B:** True: Both 2, 8.
- **C:** True: Cl is more non-metallic than S.
- **D:** True: Outer electron farther away, lost more easily.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Mg is more reactive than Na."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"Across a period, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Mg is more reactive than Na."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"Across a period, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More protons pull the same shell in.

Why not the others:
- **A:** False: Na is more metallic (left of Mg).
- **C:** False: Period number = number of shells.
- **D:** False: It decreases left to right.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Group number equals the number of electron shells."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Group number equals the number of electron shells."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: F is the most non-metallic.

Why not the others:
- **A:** False: Gaining an electron makes the ion bigger.
- **B:** False: It decreases left to right.
- **D:** False: Period number = number of shells.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"Mg is more reactive than Na."},{"key":"c","text":"Down group 1, metallic character increases."},{"key":"d","text":"Across a period, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"Mg is more reactive than Na."},{"key":"c","text":"Down group 1, metallic character increases."},{"key":"d","text":"Across a period, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Outer electron farther away, lost more easily.

Why not the others:
- **A:** False: Gaining an electron makes the ion bigger.
- **B:** False: Na is more metallic (left of Mg).
- **D:** False: It decreases left to right.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"Mg is more reactive than Na."},{"key":"c","text":"Across a period, metallic character increases."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"Mg is more reactive than Na."},{"key":"c","text":"Across a period, metallic character increases."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Cl is more non-metallic than S.

Why not the others:
- **B:** False: Na is more metallic (left of Mg).
- **C:** False: It decreases left to right.
- **D:** False: Gaining an electron makes the ion bigger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"b","text":"Mg is more reactive than Na."},{"key":"c","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"b","text":"Mg is more reactive than Na."},{"key":"c","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Na is more metallic (left of Mg).

Why not the others:
- **A:** True: F is the most non-metallic.
- **C:** True: Cl is more non-metallic than S.
- **D:** True: Outer electron farther away, lost more easily.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It decreases left to right.

Why not the others:
- **A:** True: F is the most non-metallic.
- **C:** True: More protons pull the same shell in.
- **D:** True: Outer electron farther away, lost more easily.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Mg is more reactive than Na."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Mg is more reactive than Na."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Na is more metallic (left of Mg).

Why not the others:
- **A:** True: Cl is more non-metallic than S.
- **B:** True: More protons pull the same shell in.
- **D:** True: Outer electron farther away, lost more easily.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Mg is more reactive than Na."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"Cl⁻ has a smaller radius than Cl."},{"key":"d","text":"HF is the most stable of HF, HCl, HBr, HI."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Mg is more reactive than Na."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"Cl⁻ has a smaller radius than Cl."},{"key":"d","text":"HF is the most stable of HF, HCl, HBr, HI."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: F is the most non-metallic.

Why not the others:
- **A:** False: Na is more metallic (left of Mg).
- **B:** False: It decreases left to right.
- **C:** False: Gaining an electron makes the ion bigger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"b","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"c","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"d","text":"Group number equals the number of electron shells."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"b","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"c","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"d","text":"Group number equals the number of electron shells."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Period number = number of shells.

Why not the others:
- **A:** True: Both 2, 8.
- **B:** True: Cl is more non-metallic than S.
- **C:** True: More protons pull the same shell in.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"Group number equals the number of electron shells."},{"key":"c","text":"Mg is more reactive than Na."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"Group number equals the number of electron shells."},{"key":"c","text":"Mg is more reactive than Na."},{"key":"d","text":"Down group 1, metallic character increases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Outer electron farther away, lost more easily.

Why not the others:
- **A:** False: Gaining an electron makes the ion bigger.
- **B:** False: Period number = number of shells.
- **C:** False: Na is more metallic (left of Mg).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Mg is more reactive than Na."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Mg is more reactive than Na."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Na is more metallic (left of Mg).

Why not the others:
- **A:** True: Both 2, 8.
- **B:** True: More protons pull the same shell in.
- **C:** True: F is the most non-metallic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Group number equals the number of electron shells."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Mg is more reactive than Na."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Group number equals the number of electron shells."},{"key":"b","text":"Across a period, metallic character increases."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Mg is more reactive than Na."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: F is the most non-metallic.

Why not the others:
- **A:** False: Period number = number of shells.
- **B:** False: It decreases left to right.
- **D:** False: Na is more metallic (left of Mg).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Across a period, metallic character increases."},{"key":"b","text":"Down group 1, metallic character increases."},{"key":"c","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"d","text":"Across period 3 from Na to Cl, atomic radius decreases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Across a period, metallic character increases."},{"key":"b","text":"Down group 1, metallic character increases."},{"key":"c","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"d","text":"Across period 3 from Na to Cl, atomic radius decreases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It decreases left to right.

Why not the others:
- **B:** True: Outer electron farther away, lost more easily.
- **C:** True: Both 2, 8.
- **D:** True: More protons pull the same shell in.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Across period 3 from Na to Cl, atomic radius decreases."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl⁻ has a smaller radius than Cl."},{"key":"b","text":"Na⁺ and Ne have the same electron arrangement."},{"key":"c","text":"HF is the most stable of HF, HCl, HBr, HI."},{"key":"d","text":"Across period 3 from Na to Cl, atomic radius decreases."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Gaining an electron makes the ion bigger.

Why not the others:
- **B:** True: Both 2, 8.
- **C:** True: F is the most non-metallic.
- **D:** True: More protons pull the same shell in.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Across a period, metallic character increases."},{"key":"b","text":"Group number equals the number of electron shells."},{"key":"c","text":"Cl⁻ has a smaller radius than Cl."},{"key":"d","text":"Na⁺ and Ne have the same electron arrangement."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Across a period, metallic character increases."},{"key":"b","text":"Group number equals the number of electron shells."},{"key":"c","text":"Cl⁻ has a smaller radius than Cl."},{"key":"d","text":"Na⁺ and Ne have the same electron arrangement."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Both 2, 8.

Why not the others:
- **A:** False: It decreases left to right.
- **B:** False: Period number = number of shells.
- **C:** False: Gaining an electron makes the ion bigger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"Mg is more reactive than Na."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"HClO₄ is a stronger acid than H₂SO₄."},{"key":"b","text":"Mg is more reactive than Na."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Cl is more non-metallic than S.

Why not the others:
- **B:** False: Na is more metallic (left of Mg).
- **C:** False: Period number = number of shells.
- **D:** False: Gaining an electron makes the ion bigger.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about the periodic table is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Across a period, metallic character increases."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb, 'engine:C3.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about the periodic table is correct?$j$ and x.options = $j$[{"key":"a","text":"Across a period, metallic character increases."},{"key":"b","text":"Across period 3 from Na to Cl, atomic radius decreases."},{"key":"c","text":"Group number equals the number of electron shells."},{"key":"d","text":"Cl⁻ has a smaller radius than Cl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More protons pull the same shell in.

Why not the others:
- **A:** False: It decreases left to right.
- **C:** False: Period number = number of shells.
- **D:** False: Gaining an electron makes the ion bigger.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.q001', pg_temp.tid('csca_chem', 3, 2), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C3.2.q001","topic":"C3.2","level":1,"stems":["Which substance contains only covalent bonds?"],"options":["HCl","NaCl","NaOH","MgO"],"answer":0,"why_wrong":{"1":"NaCl is ionic.","2":"NaOH has ionic (Na⁺–OH⁻) AND covalent (O–H) bonds.","3":"MgO is ionic."},"explanation":["Non-metal + non-metal → covalent."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.q002', pg_temp.tid('csca_chem', 3, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.2.q002","topic":"C3.2","level":2,"stems":["Water has a much higher boiling point than H₂S mainly because of:"],"options":["hydrogen bonding between H₂O molecules","stronger O–H covalent bonds","a larger molar mass","ionic bonds in water"],"answer":0,"why_wrong":{"1":"Boiling breaks forces BETWEEN molecules, not bonds inside them.","2":"H₂S (34) is heavier than H₂O (18).","3":"Water is covalent."},"explanation":["N, O, F with H form hydrogen bonds."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Water has a much higher boiling point than H₂S mainly because of:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"hydrogen bonding between H₂O molecules"},{"key":"b","text":"ionic bonds in water"},{"key":"c","text":"stronger O–H covalent bonds"},{"key":"d","text":"a larger molar mass"}]$j$::jsonb, 'engine:C3.2.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Water has a much higher boiling point than H₂S mainly because of:$j$ and x.options = $j$[{"key":"a","text":"hydrogen bonding between H₂O molecules"},{"key":"b","text":"ionic bonds in water"},{"key":"c","text":"stronger O–H covalent bonds"},{"key":"d","text":"a larger molar mass"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N, O, F with H form hydrogen bonds.

Why not the others:
- **B:** Water is covalent.
- **C:** Boiling breaks forces BETWEEN molecules, not bonds inside them.
- **D:** H₂S (34) is heavier than H₂O (18).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.p001', pg_temp.tid('csca_chem', 3, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.2.p001","topic":"C3.2","level":2,"stems":{"pick_true":["Which statement is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"CO₂ is a linear, non-polar molecule.","why":"The two C=O dipoles cancel."},{"text":"NaCl conducts electricity when molten.","why":"Free-moving ions."},{"text":"Diamond is a covalent network solid.","why":"Very high melting point."},{"text":"NH₃ is a polar molecule.","why":"Pyramidal shape."}],"false":[{"text":"Solid NaCl conducts electricity.","why":"Ions are fixed in the solid."},{"text":"CH₄ molecules are held together by hydrogen bonds.","why":"C–H does not hydrogen-bond."},{"text":"All substances with covalent bonds have low melting points.","why":"Diamond and SiO₂ are very high."},{"text":"H₂O is a linear molecule.","why":"It is bent (≈104.5°)."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.t001', pg_temp.tid('csca_chem', 3, 3), 'template', 1, 'csca', 'en', $j${"kind":"template","id":"C3.3.t001","topic":"C3.3","level":1,"vars":{"c1":{"set":[1,1.5,2,3,4]},"c2":{"set":[0.2,0.4,0.5,1]},"t":{"set":[2,4,5,10]}},"derived":{"v":"(c1-c2)/t"},"constraints":["c1 > c2","nice(v, 'dec2')"],"variants":[{"stems":["The concentration of a reactant falls from {c1} mol/L to {c2} mol/L in {t} s. What is the average rate of reaction?"],"answer":"v","unit":"mol/(L·s)","format":"dec2","distractors":[{"expr":"c1/t","why":"Use the CHANGE in concentration."},{"expr":"(c1-c2)*t","why":"Rate = Δc ÷ Δt."},{"expr":"c2/t","why":"Δc = {c1} − {c2}."}],"solution":["v = Δc/Δt = ({c1} − {c2})/{t}.","= {v} mol/(L·s)."]}],"concept":["Rates of different species are in the ratio of the equation coefficients."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 2 mol/L to 0.2 mol/L in 10 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"18 mol/(L·s)"},{"key":"b","text":"0.02 mol/(L·s)"},{"key":"c","text":"0.18 mol/(L·s)"},{"key":"d","text":"0.2 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 2 mol/L to 0.2 mol/L in 10 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"18 mol/(L·s)"},{"key":"b","text":"0.02 mol/(L·s)"},{"key":"c","text":"0.18 mol/(L·s)"},{"key":"d","text":"0.2 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = Δc/Δt = (2 − 0.2)/10.
= 0.18 mol/(L·s).

Why not the others:
- **A:** Rate = Δc ÷ Δt.
- **B:** Δc = 2 − 0.2.
- **D:** Use the CHANGE in concentration.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 1.5 mol/L to 0.4 mol/L in 10 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.11 mol/(L·s)"},{"key":"b","text":"0.15 mol/(L·s)"},{"key":"c","text":"11 mol/(L·s)"},{"key":"d","text":"0.04 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 1.5 mol/L to 0.4 mol/L in 10 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"0.11 mol/(L·s)"},{"key":"b","text":"0.15 mol/(L·s)"},{"key":"c","text":"11 mol/(L·s)"},{"key":"d","text":"0.04 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = Δc/Δt = (1.5 − 0.4)/10.
= 0.11 mol/(L·s).

Why not the others:
- **B:** Use the CHANGE in concentration.
- **C:** Rate = Δc ÷ Δt.
- **D:** Δc = 1.5 − 0.4.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 1 mol/L to 0.4 mol/L in 2 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.5 mol/(L·s)"},{"key":"b","text":"0.3 mol/(L·s)"},{"key":"c","text":"1.2 mol/(L·s)"},{"key":"d","text":"0.2 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 1 mol/L to 0.4 mol/L in 2 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"0.5 mol/(L·s)"},{"key":"b","text":"0.3 mol/(L·s)"},{"key":"c","text":"1.2 mol/(L·s)"},{"key":"d","text":"0.2 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = Δc/Δt = (1 − 0.4)/2.
= 0.3 mol/(L·s).

Why not the others:
- **A:** Use the CHANGE in concentration.
- **C:** Rate = Δc ÷ Δt.
- **D:** Δc = 1 − 0.4.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 4 mol/L to 0.2 mol/L in 2 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.9 mol/(L·s)"},{"key":"b","text":"0.1 mol/(L·s)"},{"key":"c","text":"7.6 mol/(L·s)"},{"key":"d","text":"2 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 4 mol/L to 0.2 mol/L in 2 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"1.9 mol/(L·s)"},{"key":"b","text":"0.1 mol/(L·s)"},{"key":"c","text":"7.6 mol/(L·s)"},{"key":"d","text":"2 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = Δc/Δt = (4 − 0.2)/2.
= 1.9 mol/(L·s).

Why not the others:
- **B:** Δc = 4 − 0.2.
- **C:** Rate = Δc ÷ Δt.
- **D:** Use the CHANGE in concentration.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 1 mol/L to 0.4 mol/L in 10 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.06 mol/(L·s)"},{"key":"b","text":"6 mol/(L·s)"},{"key":"c","text":"0.04 mol/(L·s)"},{"key":"d","text":"0.1 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 1 mol/L to 0.4 mol/L in 10 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"0.06 mol/(L·s)"},{"key":"b","text":"6 mol/(L·s)"},{"key":"c","text":"0.04 mol/(L·s)"},{"key":"d","text":"0.1 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = Δc/Δt = (1 − 0.4)/10.
= 0.06 mol/(L·s).

Why not the others:
- **B:** Rate = Δc ÷ Δt.
- **C:** Δc = 1 − 0.4.
- **D:** Use the CHANGE in concentration.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 4 mol/L to 0.2 mol/L in 10 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.02 mol/(L·s)"},{"key":"b","text":"0.4 mol/(L·s)"},{"key":"c","text":"0.38 mol/(L·s)"},{"key":"d","text":"38 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 4 mol/L to 0.2 mol/L in 10 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"0.02 mol/(L·s)"},{"key":"b","text":"0.4 mol/(L·s)"},{"key":"c","text":"0.38 mol/(L·s)"},{"key":"d","text":"38 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = Δc/Δt = (4 − 0.2)/10.
= 0.38 mol/(L·s).

Why not the others:
- **A:** Δc = 4 − 0.2.
- **B:** Use the CHANGE in concentration.
- **D:** Rate = Δc ÷ Δt.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 3 mol/L to 0.2 mol/L in 2 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"1.4 mol/(L·s)"},{"key":"b","text":"0.1 mol/(L·s)"},{"key":"c","text":"1.5 mol/(L·s)"},{"key":"d","text":"5.6 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 3 mol/L to 0.2 mol/L in 2 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"1.4 mol/(L·s)"},{"key":"b","text":"0.1 mol/(L·s)"},{"key":"c","text":"1.5 mol/(L·s)"},{"key":"d","text":"5.6 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$v = Δc/Δt = (3 − 0.2)/2.
= 1.4 mol/(L·s).

Why not the others:
- **B:** Δc = 3 − 0.2.
- **C:** Use the CHANGE in concentration.
- **D:** Rate = Δc ÷ Δt.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 4 mol/L to 0.5 mol/L in 5 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.8 mol/(L·s)"},{"key":"b","text":"0.7 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"17.5 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 4 mol/L to 0.5 mol/L in 5 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"0.8 mol/(L·s)"},{"key":"b","text":"0.7 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"17.5 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = Δc/Δt = (4 − 0.5)/5.
= 0.7 mol/(L·s).

Why not the others:
- **A:** Use the CHANGE in concentration.
- **C:** Δc = 4 − 0.5.
- **D:** Rate = Δc ÷ Δt.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 3 mol/L to 0.2 mol/L in 10 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.02 mol/(L·s)"},{"key":"b","text":"28 mol/(L·s)"},{"key":"c","text":"0.3 mol/(L·s)"},{"key":"d","text":"0.28 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 3 mol/L to 0.2 mol/L in 10 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"0.02 mol/(L·s)"},{"key":"b","text":"28 mol/(L·s)"},{"key":"c","text":"0.3 mol/(L·s)"},{"key":"d","text":"0.28 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$v = Δc/Δt = (3 − 0.2)/10.
= 0.28 mol/(L·s).

Why not the others:
- **A:** Δc = 3 − 0.2.
- **B:** Rate = Δc ÷ Δt.
- **C:** Use the CHANGE in concentration.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 1.5 mol/L to 0.2 mol/L in 2 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"2.6 mol/(L·s)"},{"key":"b","text":"0.65 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"0.75 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 1.5 mol/L to 0.2 mol/L in 2 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"2.6 mol/(L·s)"},{"key":"b","text":"0.65 mol/(L·s)"},{"key":"c","text":"0.1 mol/(L·s)"},{"key":"d","text":"0.75 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = Δc/Δt = (1.5 − 0.2)/2.
= 0.65 mol/(L·s).

Why not the others:
- **A:** Rate = Δc ÷ Δt.
- **C:** Δc = 1.5 − 0.2.
- **D:** Use the CHANGE in concentration.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 1.5 mol/L to 0.5 mol/L in 5 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"5 mol/(L·s)"},{"key":"b","text":"0.3 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"0.1 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 1.5 mol/L to 0.5 mol/L in 5 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"5 mol/(L·s)"},{"key":"b","text":"0.3 mol/(L·s)"},{"key":"c","text":"0.2 mol/(L·s)"},{"key":"d","text":"0.1 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$v = Δc/Δt = (1.5 − 0.5)/5.
= 0.2 mol/(L·s).

Why not the others:
- **A:** Rate = Δc ÷ Δt.
- **B:** Use the CHANGE in concentration.
- **D:** Δc = 1.5 − 0.5.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$The concentration of a reactant falls from 2 mol/L to 0.2 mol/L in 2 s. What is the average rate of reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"0.1 mol/(L·s)"},{"key":"b","text":"0.9 mol/(L·s)"},{"key":"c","text":"1 mol/(L·s)"},{"key":"d","text":"3.6 mol/(L·s)"}]$j$::jsonb, 'engine:C3.3.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$The concentration of a reactant falls from 2 mol/L to 0.2 mol/L in 2 s. What is the average rate of reaction?$j$ and x.options = $j$[{"key":"a","text":"0.1 mol/(L·s)"},{"key":"b","text":"0.9 mol/(L·s)"},{"key":"c","text":"1 mol/(L·s)"},{"key":"d","text":"3.6 mol/(L·s)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$v = Δc/Δt = (2 − 0.2)/2.
= 0.9 mol/(L·s).

Why not the others:
- **A:** Δc = 2 − 0.2.
- **C:** Use the CHANGE in concentration.
- **D:** Rate = Δc ÷ Δt.

> Rates of different species are in the ratio of the equation coefficients.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.q001', pg_temp.tid('csca_chem', 3, 3), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.3.q001","topic":"C3.3","level":2,"stems":["For N₂(g) + 3H₂(g) ⇌ 2NH₃(g), ΔH < 0, which change shifts the equilibrium to the right?"],"options":["increasing the pressure","raising the temperature","adding a catalyst","removing some N₂"],"answer":0,"why_wrong":{"1":"Exothermic forward: heating shifts LEFT.","2":"A catalyst speeds both directions; no shift.","3":"Removing a reactant shifts left."},"explanation":["4 mol gas → 2 mol gas: higher pressure favours fewer gas moles."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.p001', pg_temp.tid('csca_chem', 3, 3), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.3.p001","topic":"C3.3","level":2,"stems":{"pick_true":["Which statement about rate and equilibrium is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"A catalyst lowers the activation energy.","why":"More molecules have enough energy."},{"text":"At equilibrium the forward and reverse rates are equal.","why":"Dynamic equilibrium."},{"text":"Raising the temperature increases the rate of most reactions.","why":"More successful collisions."},{"text":"The equilibrium constant K depends only on temperature.","why":"Not on concentration or pressure."}],"false":[{"text":"A catalyst increases the yield at equilibrium.","why":"It only gets there faster."},{"text":"At equilibrium the reaction stops.","why":"It continues both ways at equal rates."},{"text":"Adding a solid reactant always shifts the equilibrium.","why":"Solids do not appear in K."},{"text":"Raising the temperature always increases K.","why":"Only for endothermic reactions."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The equilibrium constant K depends only on temperature."},{"key":"b","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"A catalyst lowers the activation energy."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The equilibrium constant K depends only on temperature."},{"key":"b","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"A catalyst lowers the activation energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Solids do not appear in K.

Why not the others:
- **A:** True: Not on concentration or pressure.
- **C:** True: Dynamic equilibrium.
- **D:** True: More molecules have enough energy.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"The equilibrium constant K depends only on temperature."},{"key":"d","text":"Raising the temperature increases the rate of most reactions."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"The equilibrium constant K depends only on temperature."},{"key":"d","text":"Raising the temperature increases the rate of most reactions."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Only for endothermic reactions.

Why not the others:
- **A:** True: Dynamic equilibrium.
- **C:** True: Not on concentration or pressure.
- **D:** True: More successful collisions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"Adding a solid reactant always shifts the equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"Adding a solid reactant always shifts the equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: More successful collisions.

Why not the others:
- **B:** False: It continues both ways at equal rates.
- **C:** False: It only gets there faster.
- **D:** False: Solids do not appear in K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"The equilibrium constant K depends only on temperature."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"The equilibrium constant K depends only on temperature."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Not on concentration or pressure.

Why not the others:
- **A:** False: Only for endothermic reactions.
- **B:** False: It continues both ways at equal rates.
- **C:** False: Solids do not appear in K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"A catalyst increases the yield at equilibrium."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"A catalyst lowers the activation energy."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"A catalyst increases the yield at equilibrium."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"A catalyst lowers the activation energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: More molecules have enough energy.

Why not the others:
- **A:** False: Only for endothermic reactions.
- **B:** False: It only gets there faster.
- **C:** False: Solids do not appear in K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It continues both ways at equal rates.

Why not the others:
- **A:** True: More successful collisions.
- **B:** True: Not on concentration or pressure.
- **C:** True: More molecules have enough energy.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"A catalyst lowers the activation energy."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"Raising the temperature increases the rate of most reactions."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"A catalyst lowers the activation energy."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"Raising the temperature increases the rate of most reactions."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Only for endothermic reactions.

Why not the others:
- **B:** True: More molecules have enough energy.
- **C:** True: Dynamic equilibrium.
- **D:** True: More successful collisions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"c","text":"The equilibrium constant K depends only on temperature."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"c","text":"The equilibrium constant K depends only on temperature."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Not on concentration or pressure.

Why not the others:
- **A:** False: Only for endothermic reactions.
- **B:** False: Solids do not appear in K.
- **D:** False: It only gets there faster.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"A catalyst lowers the activation energy."},{"key":"c","text":"Raising the temperature increases the rate of most reactions."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"A catalyst lowers the activation energy."},{"key":"c","text":"Raising the temperature increases the rate of most reactions."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It continues both ways at equal rates.

Why not the others:
- **A:** True: Dynamic equilibrium.
- **B:** True: More molecules have enough energy.
- **C:** True: More successful collisions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"At equilibrium the reaction stops."},{"key":"d","text":"At equilibrium the forward and reverse rates are equal."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"At equilibrium the reaction stops."},{"key":"d","text":"At equilibrium the forward and reverse rates are equal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It continues both ways at equal rates.

Why not the others:
- **A:** True: More successful collisions.
- **B:** True: Not on concentration or pressure.
- **D:** True: Dynamic equilibrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"At equilibrium the reaction stops."},{"key":"b","text":"Raising the temperature increases the rate of most reactions."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"Raising the temperature always increases K."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"At equilibrium the reaction stops."},{"key":"b","text":"Raising the temperature increases the rate of most reactions."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"Raising the temperature always increases K."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More successful collisions.

Why not the others:
- **A:** False: It continues both ways at equal rates.
- **C:** False: It only gets there faster.
- **D:** False: Only for endothermic reactions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"b","text":"Raising the temperature increases the rate of most reactions."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"At equilibrium the forward and reverse rates are equal."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"b","text":"Raising the temperature increases the rate of most reactions."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"At equilibrium the forward and reverse rates are equal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Solids do not appear in K.

Why not the others:
- **B:** True: More successful collisions.
- **C:** True: More molecules have enough energy.
- **D:** True: Dynamic equilibrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The equilibrium constant K depends only on temperature."},{"key":"b","text":"At equilibrium the forward and reverse rates are equal."},{"key":"c","text":"Raising the temperature increases the rate of most reactions."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The equilibrium constant K depends only on temperature."},{"key":"b","text":"At equilibrium the forward and reverse rates are equal."},{"key":"c","text":"Raising the temperature increases the rate of most reactions."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It only gets there faster.

Why not the others:
- **A:** True: Not on concentration or pressure.
- **B:** True: Dynamic equilibrium.
- **C:** True: More successful collisions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"At equilibrium the forward and reverse rates are equal."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"Adding a solid reactant always shifts the equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"At equilibrium the forward and reverse rates are equal."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"Adding a solid reactant always shifts the equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Dynamic equilibrium.

Why not the others:
- **A:** False: Only for endothermic reactions.
- **C:** False: It only gets there faster.
- **D:** False: Solids do not appear in K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A catalyst lowers the activation energy."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"A catalyst lowers the activation energy."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: More molecules have enough energy.

Why not the others:
- **B:** False: It continues both ways at equal rates.
- **C:** False: Solids do not appear in K.
- **D:** False: It only gets there faster.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"A catalyst increases the yield at equilibrium."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"Raising the temperature increases the rate of most reactions."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"A catalyst increases the yield at equilibrium."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"Raising the temperature increases the rate of most reactions."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It only gets there faster.

Why not the others:
- **A:** True: Dynamic equilibrium.
- **C:** True: More molecules have enough energy.
- **D:** True: More successful collisions.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"The equilibrium constant K depends only on temperature."},{"key":"d","text":"A catalyst lowers the activation energy."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"The equilibrium constant K depends only on temperature."},{"key":"d","text":"A catalyst lowers the activation energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Only for endothermic reactions.

Why not the others:
- **A:** True: Dynamic equilibrium.
- **C:** True: Not on concentration or pressure.
- **D:** True: More molecules have enough energy.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"Raising the temperature increases the rate of most reactions."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"Raising the temperature increases the rate of most reactions."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: More successful collisions.

Why not the others:
- **A:** False: Solids do not appear in K.
- **B:** False: Only for endothermic reactions.
- **D:** False: It continues both ways at equal rates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"Adding a solid reactant always shifts the equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"Adding a solid reactant always shifts the equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Solids do not appear in K.

Why not the others:
- **A:** True: More successful collisions.
- **B:** True: Not on concentration or pressure.
- **C:** True: Dynamic equilibrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"A catalyst lowers the activation energy."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature increases the rate of most reactions."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"A catalyst lowers the activation energy."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Solids do not appear in K.

Why not the others:
- **A:** True: More successful collisions.
- **B:** True: Not on concentration or pressure.
- **D:** True: More molecules have enough energy.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A catalyst increases the yield at equilibrium."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"Raising the temperature increases the rate of most reactions."},{"key":"d","text":"Adding a solid reactant always shifts the equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"A catalyst increases the yield at equilibrium."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"Raising the temperature increases the rate of most reactions."},{"key":"d","text":"Adding a solid reactant always shifts the equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: More successful collisions.

Why not the others:
- **A:** False: It only gets there faster.
- **B:** False: Only for endothermic reactions.
- **D:** False: Solids do not appear in K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"At equilibrium the reaction stops."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"At equilibrium the reaction stops."},{"key":"b","text":"Raising the temperature always increases K."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: More molecules have enough energy.

Why not the others:
- **A:** False: It continues both ways at equal rates.
- **B:** False: Only for endothermic reactions.
- **D:** False: It only gets there faster.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"At equilibrium the forward and reverse rates are equal."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"At equilibrium the forward and reverse rates are equal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Dynamic equilibrium.

Why not the others:
- **A:** False: Only for endothermic reactions.
- **B:** False: It continues both ways at equal rates.
- **C:** False: It only gets there faster.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"At equilibrium the reaction stops."},{"key":"b","text":"A catalyst increases the yield at equilibrium."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"The equilibrium constant K depends only on temperature."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"At equilibrium the reaction stops."},{"key":"b","text":"A catalyst increases the yield at equilibrium."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"The equilibrium constant K depends only on temperature."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Not on concentration or pressure.

Why not the others:
- **A:** False: It continues both ways at equal rates.
- **B:** False: It only gets there faster.
- **C:** False: Solids do not appear in K.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"At equilibrium the forward and reverse rates are equal."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Raising the temperature always increases K."},{"key":"b","text":"At equilibrium the forward and reverse rates are equal."},{"key":"c","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Dynamic equilibrium.

Why not the others:
- **A:** False: Only for endothermic reactions.
- **C:** False: Solids do not appear in K.
- **D:** False: It continues both ways at equal rates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"The equilibrium constant K depends only on temperature."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"At equilibrium the forward and reverse rates are equal."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"A catalyst lowers the activation energy."},{"key":"d","text":"The equilibrium constant K depends only on temperature."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It continues both ways at equal rates.

Why not the others:
- **A:** True: Dynamic equilibrium.
- **C:** True: More molecules have enough energy.
- **D:** True: Not on concentration or pressure.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A catalyst lowers the activation energy."},{"key":"b","text":"Raising the temperature increases the rate of most reactions."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"The equilibrium constant K depends only on temperature."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A catalyst lowers the activation energy."},{"key":"b","text":"Raising the temperature increases the rate of most reactions."},{"key":"c","text":"A catalyst increases the yield at equilibrium."},{"key":"d","text":"The equilibrium constant K depends only on temperature."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It only gets there faster.

Why not the others:
- **A:** True: More molecules have enough energy.
- **B:** True: More successful collisions.
- **D:** True: Not on concentration or pressure.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"b","text":"At equilibrium the reaction stops."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Dynamic equilibrium.

Why not the others:
- **A:** False: Solids do not appear in K.
- **B:** False: It continues both ways at equal rates.
- **D:** False: It only gets there faster.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A catalyst lowers the activation energy."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A catalyst lowers the activation energy."},{"key":"b","text":"The equilibrium constant K depends only on temperature."},{"key":"c","text":"At equilibrium the forward and reverse rates are equal."},{"key":"d","text":"A catalyst increases the yield at equilibrium."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It only gets there faster.

Why not the others:
- **A:** True: More molecules have enough energy.
- **B:** True: Not on concentration or pressure.
- **C:** True: Dynamic equilibrium.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about rate and equilibrium is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A catalyst lowers the activation energy."},{"key":"b","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"c","text":"Raising the temperature always increases K."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb, 'engine:C3.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about rate and equilibrium is correct?$j$ and x.options = $j$[{"key":"a","text":"A catalyst lowers the activation energy."},{"key":"b","text":"Adding a solid reactant always shifts the equilibrium."},{"key":"c","text":"Raising the temperature always increases K."},{"key":"d","text":"At equilibrium the reaction stops."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: More molecules have enough energy.

Why not the others:
- **B:** False: Solids do not appear in K.
- **C:** False: Only for endothermic reactions.
- **D:** False: It continues both ways at equal rates.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.q001', pg_temp.tid('csca_chem', 3, 4), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C3.4.q001","topic":"C3.4","level":1,"stems":["Which is a weak electrolyte?"],"options":["CH₃COOH","HCl","NaOH","NaCl"],"answer":0,"why_wrong":{"1":"HCl ionises completely.","2":"NaOH is a strong base.","3":"Salts like NaCl are strong electrolytes."},"explanation":["Acetic acid ionises only partly."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.q002', pg_temp.tid('csca_chem', 3, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.4.q002","topic":"C3.4","level":2,"stems":["An aqueous solution of which salt is basic?"],"options":["Na₂CO₃","NaCl","NH₄Cl","KNO₃"],"answer":0,"why_wrong":{"1":"Strong acid + strong base salt: neutral.","2":"NH₄⁺ hydrolyses: acidic.","3":"Neutral."},"explanation":["CO₃²⁻ + H₂O ⇌ HCO₃⁻ + OH⁻ (salt of a weak acid and strong base)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$An aqueous solution of which salt is basic?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"KNO₃"},{"key":"b","text":"Na₂CO₃"},{"key":"c","text":"NH₄Cl"},{"key":"d","text":"NaCl"}]$j$::jsonb, 'engine:C3.4.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$An aqueous solution of which salt is basic?$j$ and x.options = $j$[{"key":"a","text":"KNO₃"},{"key":"b","text":"Na₂CO₃"},{"key":"c","text":"NH₄Cl"},{"key":"d","text":"NaCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$CO₃²⁻ + H₂O ⇌ HCO₃⁻ + OH⁻ (salt of a weak acid and strong base).

Why not the others:
- **A:** Neutral.
- **C:** NH₄⁺ hydrolyses: acidic.
- **D:** Strong acid + strong base salt: neutral.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.p001', pg_temp.tid('csca_chem', 3, 4), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.4.p001","topic":"C3.4","level":3,"stems":{"pick_true":["Which statement about aqueous solutions (25 °C) is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"In pure water [H⁺][OH⁻] = 1 × 10⁻¹⁴.","why":"Kw at 25 °C."},{"text":"Diluting CH₃COOH increases its degree of ionisation.","why":"Le Chatelier: more ions form."},{"text":"NH₄Cl solution has pH < 7.","why":"NH₄⁺ hydrolysis gives H⁺."},{"text":"In 0.1 mol/L HCl, [OH⁻] = 1 × 10⁻¹³ mol/L.","why":"Kw/[H⁺]."}],"false":[{"text":"0.1 mol/L CH₃COOH has pH = 1.","why":"It is weak: pH > 1."},{"text":"A neutral solution always has pH 7.","why":"Only at 25 °C."},{"text":"Adding acid increases Kw.","why":"Kw depends only on temperature."},{"text":"BaSO₄ is a weak electrolyte because it is insoluble.","why":"What dissolves ionises fully: strong electrolyte."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.1.p001', pg_temp.tid('csca_chem', 4, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.1.p001","topic":"C4.1","level":1,"stems":{"pick_true":["Which laboratory operation is correct?"],"pick_false":["Which laboratory operation is NOT correct?"]},"true":[{"text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring.","why":"Lots of heat; acid into water."},{"text":"Light an alcohol lamp with a match.","why":"Never from another lamp."},{"text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃.","why":"Remove first, then neutralise mildly."},{"text":"Heat a test tube with its mouth pointing away from people.","why":"Liquid may spurt out."}],"false":[{"text":"Pour water into concentrated H₂SO₄ to dilute it.","why":"Boils and splashes violently."},{"text":"Smell a gas by putting your nose right over the tube.","why":"Waft it towards you."},{"text":"Weigh NaOH directly on filter paper.","why":"It absorbs water and corrodes: use a beaker."},{"text":"Put out a burning alcohol spill with water.","why":"Cover with a damp cloth."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"b","text":"Smell a gas by putting your nose right over the tube."},{"key":"c","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"b","text":"Smell a gas by putting your nose right over the tube."},{"key":"c","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Waft it towards you.

Why not the others:
- **A:** True: Lots of heat; acid into water.
- **C:** True: Remove first, then neutralise mildly.
- **D:** True: Liquid may spurt out.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light an alcohol lamp with a match."},{"key":"b","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"c","text":"Smell a gas by putting your nose right over the tube."},{"key":"d","text":"Put out a burning alcohol spill with water."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Light an alcohol lamp with a match."},{"key":"b","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"c","text":"Smell a gas by putting your nose right over the tube."},{"key":"d","text":"Put out a burning alcohol spill with water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Never from another lamp.

Why not the others:
- **B:** False: Boils and splashes violently.
- **C:** False: Waft it towards you.
- **D:** False: Cover with a damp cloth.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"b","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"c","text":"Light an alcohol lamp with a match."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"b","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"c","text":"Light an alcohol lamp with a match."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Boils and splashes violently.

Why not the others:
- **A:** True: Lots of heat; acid into water.
- **C:** True: Never from another lamp.
- **D:** True: Remove first, then neutralise mildly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"b","text":"Put out a burning alcohol spill with water."},{"key":"c","text":"Heat a test tube with its mouth pointing away from people."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"b","text":"Put out a burning alcohol spill with water."},{"key":"c","text":"Heat a test tube with its mouth pointing away from people."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Cover with a damp cloth.

Why not the others:
- **A:** True: Lots of heat; acid into water.
- **C:** True: Liquid may spurt out.
- **D:** True: Never from another lamp.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Put out a burning alcohol spill with water."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Put out a burning alcohol spill with water."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Lots of heat; acid into water.

Why not the others:
- **A:** False: Waft it towards you.
- **B:** False: Cover with a damp cloth.
- **D:** False: It absorbs water and corrodes: use a beaker.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Liquid may spurt out.

Why not the others:
- **A:** False: Boils and splashes violently.
- **C:** False: Cover with a damp cloth.
- **D:** False: It absorbs water and corrodes: use a beaker.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"c","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"c","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Lots of heat; acid into water.

Why not the others:
- **A:** False: Waft it towards you.
- **C:** False: Boils and splashes violently.
- **D:** False: It absorbs water and corrodes: use a beaker.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"b","text":"Weigh NaOH directly on filter paper."},{"key":"c","text":"Light an alcohol lamp with a match."},{"key":"d","text":"Smell a gas by putting your nose right over the tube."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"b","text":"Weigh NaOH directly on filter paper."},{"key":"c","text":"Light an alcohol lamp with a match."},{"key":"d","text":"Smell a gas by putting your nose right over the tube."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Never from another lamp.

Why not the others:
- **A:** False: Boils and splashes violently.
- **B:** False: It absorbs water and corrodes: use a beaker.
- **D:** False: Waft it towards you.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Put out a burning alcohol spill with water."},{"key":"b","text":"Smell a gas by putting your nose right over the tube."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Pour water into concentrated H₂SO₄ to dilute it."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Put out a burning alcohol spill with water."},{"key":"b","text":"Smell a gas by putting your nose right over the tube."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Pour water into concentrated H₂SO₄ to dilute it."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Lots of heat; acid into water.

Why not the others:
- **A:** False: Cover with a damp cloth.
- **B:** False: Waft it towards you.
- **D:** False: Boils and splashes violently.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light an alcohol lamp with a match."},{"key":"b","text":"Smell a gas by putting your nose right over the tube."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Light an alcohol lamp with a match."},{"key":"b","text":"Smell a gas by putting your nose right over the tube."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Never from another lamp.

Why not the others:
- **B:** False: Waft it towards you.
- **C:** False: Cover with a damp cloth.
- **D:** False: It absorbs water and corrodes: use a beaker.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It absorbs water and corrodes: use a beaker.

Why not the others:
- **B:** True: Liquid may spurt out.
- **C:** True: Lots of heat; acid into water.
- **D:** True: Never from another lamp.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Put out a burning alcohol spill with water."},{"key":"b","text":"Light an alcohol lamp with a match."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Put out a burning alcohol spill with water."},{"key":"b","text":"Light an alcohol lamp with a match."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Cover with a damp cloth.

Why not the others:
- **B:** True: Never from another lamp.
- **C:** True: Lots of heat; acid into water.
- **D:** True: Remove first, then neutralise mildly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Light an alcohol lamp with a match."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Light an alcohol lamp with a match."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It absorbs water and corrodes: use a beaker.

Why not the others:
- **B:** True: Never from another lamp.
- **C:** True: Lots of heat; acid into water.
- **D:** True: Remove first, then neutralise mildly.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Light an alcohol lamp with a match."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Light an alcohol lamp with a match."},{"key":"d","text":"Weigh NaOH directly on filter paper."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It absorbs water and corrodes: use a beaker.

Why not the others:
- **A:** True: Remove first, then neutralise mildly.
- **B:** True: Liquid may spurt out.
- **C:** True: Never from another lamp.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Smell a gas by putting your nose right over the tube."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Smell a gas by putting your nose right over the tube."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Remove first, then neutralise mildly.

Why not the others:
- **A:** False: It absorbs water and corrodes: use a beaker.
- **B:** False: Waft it towards you.
- **C:** False: Cover with a damp cloth.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"c","text":"Heat a test tube with its mouth pointing away from people."},{"key":"d","text":"Smell a gas by putting your nose right over the tube."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"c","text":"Heat a test tube with its mouth pointing away from people."},{"key":"d","text":"Smell a gas by putting your nose right over the tube."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Liquid may spurt out.

Why not the others:
- **A:** False: It absorbs water and corrodes: use a beaker.
- **B:** False: Boils and splashes violently.
- **D:** False: Waft it towards you.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Light an alcohol lamp with a match."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Light an alcohol lamp with a match."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Waft it towards you.

Why not the others:
- **B:** True: Never from another lamp.
- **C:** True: Lots of heat; acid into water.
- **D:** True: Liquid may spurt out.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Smell a gas by putting your nose right over the tube."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Weigh NaOH directly on filter paper."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Smell a gas by putting your nose right over the tube."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Liquid may spurt out.

Why not the others:
- **A:** False: It absorbs water and corrodes: use a beaker.
- **C:** False: Cover with a damp cloth.
- **D:** False: Waft it towards you.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Weigh NaOH directly on filter paper."},{"key":"c","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"d","text":"Put out a burning alcohol spill with water."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Weigh NaOH directly on filter paper."},{"key":"c","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"d","text":"Put out a burning alcohol spill with water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Remove first, then neutralise mildly.

Why not the others:
- **B:** False: It absorbs water and corrodes: use a beaker.
- **C:** False: Boils and splashes violently.
- **D:** False: Cover with a damp cloth.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"c","text":"Heat a test tube with its mouth pointing away from people."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"c","text":"Heat a test tube with its mouth pointing away from people."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Waft it towards you.

Why not the others:
- **B:** True: Remove first, then neutralise mildly.
- **C:** True: Liquid may spurt out.
- **D:** True: Never from another lamp.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"c","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"d","text":"Put out a burning alcohol spill with water."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"c","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"d","text":"Put out a burning alcohol spill with water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Remove first, then neutralise mildly.

Why not the others:
- **A:** False: Waft it towards you.
- **C:** False: Boils and splashes violently.
- **D:** False: Cover with a damp cloth.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"b","text":"Heat a test tube with its mouth pointing away from people."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Boils and splashes violently.

Why not the others:
- **B:** True: Liquid may spurt out.
- **C:** True: Lots of heat; acid into water.
- **D:** True: Never from another lamp.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Put out a burning alcohol spill with water."},{"key":"c","text":"Light an alcohol lamp with a match."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Put out a burning alcohol spill with water."},{"key":"c","text":"Light an alcohol lamp with a match."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Cover with a damp cloth.

Why not the others:
- **A:** True: Remove first, then neutralise mildly.
- **C:** True: Never from another lamp.
- **D:** True: Liquid may spurt out.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Smell a gas by putting your nose right over the tube."},{"key":"b","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Liquid may spurt out.

Why not the others:
- **A:** False: Waft it towards you.
- **B:** False: Boils and splashes violently.
- **C:** False: Cover with a damp cloth.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"b","text":"Weigh NaOH directly on filter paper."},{"key":"c","text":"Smell a gas by putting your nose right over the tube."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"b","text":"Weigh NaOH directly on filter paper."},{"key":"c","text":"Smell a gas by putting your nose right over the tube."},{"key":"d","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Remove first, then neutralise mildly.

Why not the others:
- **A:** False: Boils and splashes violently.
- **B:** False: It absorbs water and corrodes: use a beaker.
- **C:** False: Waft it towards you.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light an alcohol lamp with a match."},{"key":"b","text":"Weigh NaOH directly on filter paper."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Pour water into concentrated H₂SO₄ to dilute it."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is correct?$j$ and x.options = $j$[{"key":"a","text":"Light an alcohol lamp with a match."},{"key":"b","text":"Weigh NaOH directly on filter paper."},{"key":"c","text":"Put out a burning alcohol spill with water."},{"key":"d","text":"Pour water into concentrated H₂SO₄ to dilute it."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Never from another lamp.

Why not the others:
- **B:** False: It absorbs water and corrodes: use a beaker.
- **C:** False: Cover with a damp cloth.
- **D:** False: Boils and splashes violently.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Put out a burning alcohol spill with water."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Put out a burning alcohol spill with water."},{"key":"c","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Cover with a damp cloth.

Why not the others:
- **A:** True: Remove first, then neutralise mildly.
- **C:** True: Lots of heat; acid into water.
- **D:** True: Liquid may spurt out.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Light an alcohol lamp with a match."},{"key":"b","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"c","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Light an alcohol lamp with a match."},{"key":"b","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"c","text":"Pour water into concentrated H₂SO₄ to dilute it."},{"key":"d","text":"Heat a test tube with its mouth pointing away from people."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Boils and splashes violently.

Why not the others:
- **A:** True: Never from another lamp.
- **B:** True: Remove first, then neutralise mildly.
- **D:** True: Liquid may spurt out.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"c","text":"Smell a gas by putting your nose right over the tube."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"c","text":"Smell a gas by putting your nose right over the tube."},{"key":"d","text":"Light an alcohol lamp with a match."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Waft it towards you.

Why not the others:
- **A:** True: Remove first, then neutralise mildly.
- **B:** True: Lots of heat; acid into water.
- **D:** True: Never from another lamp.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which laboratory operation is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"c","text":"Heat a test tube with its mouth pointing away from people."},{"key":"d","text":"Pour water into concentrated H₂SO₄ to dilute it."}]$j$::jsonb, 'engine:C4.1.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which laboratory operation is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Wash acid spilt on skin with plenty of water, then dilute NaHCO₃."},{"key":"b","text":"Dilute concentrated H₂SO₄ by pouring the acid slowly into water while stirring."},{"key":"c","text":"Heat a test tube with its mouth pointing away from people."},{"key":"d","text":"Pour water into concentrated H₂SO₄ to dilute it."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Boils and splashes violently.

Why not the others:
- **A:** True: Remove first, then neutralise mildly.
- **B:** True: Lots of heat; acid into water.
- **C:** True: Liquid may spurt out.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.1.q001', pg_temp.tid('csca_chem', 4, 1), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.1.q001","topic":"C4.1","level":2,"stems":["To prepare 100 mL of 0.1 mol/L NaCl solution accurately, the essential glassware is:"],"options":["a 100 mL volumetric flask","a 100 mL measuring cylinder","a 100 mL beaker","a conical flask"],"answer":0,"why_wrong":{"1":"Measuring cylinders are not accurate enough.","2":"Beakers are only rough.","3":"Not calibrated."},"explanation":["Volumetric flasks hold an exact volume at the mark."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.2.q001', pg_temp.tid('csca_chem', 4, 2), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C4.2.q001","topic":"C4.2","level":1,"stems":["Which gas is collected by upward displacement of air (container mouth DOWN)?"],"options":["NH₃","CO₂","Cl₂","O₂ (by this method only)"],"answer":0,"why_wrong":{"1":"CO₂ (44) is heavier than air: mouth up.","2":"Cl₂ (71) is heavier than air.","3":"O₂ is usually collected over water or by downward displacement."},"explanation":["NH₃ (17) is lighter than air and very soluble in water."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which gas is collected by upward displacement of air (container mouth DOWN)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"CO₂"},{"key":"b","text":"NH₃"},{"key":"c","text":"Cl₂"},{"key":"d","text":"O₂ (by this method only)"}]$j$::jsonb, 'engine:C4.2.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which gas is collected by upward displacement of air (container mouth DOWN)?$j$ and x.options = $j$[{"key":"a","text":"CO₂"},{"key":"b","text":"NH₃"},{"key":"c","text":"Cl₂"},{"key":"d","text":"O₂ (by this method only)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$NH₃ (17) is lighter than air and very soluble in water.

Why not the others:
- **A:** CO₂ (44) is heavier than air: mouth up.
- **C:** Cl₂ (71) is heavier than air.
- **D:** O₂ is usually collected over water or by downward displacement.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.2.q002', pg_temp.tid('csca_chem', 4, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.2.q002","topic":"C4.2","level":2,"stems":["Which test identifies NH₃?"],"options":["turns moist red litmus paper blue","relights a glowing splint","turns limewater milky","pops with a lighted splint"],"answer":0,"why_wrong":{"1":"That is O₂.","2":"That is CO₂.","3":"That is H₂."},"explanation":["NH₃ is the only common basic gas."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.2.p001', pg_temp.tid('csca_chem', 4, 2), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.2.p001","topic":"C4.2","level":2,"stems":{"pick_true":["Which statement about preparing gases in the lab is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"CO₂: CaCO₃ + dilute HCl.","why":"CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂."},{"text":"O₂: heat KMnO₄.","why":"2KMnO₄ → K₂MnO₄ + MnO₂ + O₂."},{"text":"H₂: Zn + dilute H₂SO₄.","why":"Zn + H₂SO₄ → ZnSO₄ + H₂."},{"text":"Cl₂: MnO₂ + concentrated HCl, heated.","why":"Dilute HCl does not react."}],"false":[{"text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily).","why":"CaSO₄ coats the lumps and stops it."},{"text":"Collect NH₃ over water.","why":"NH₃ dissolves in water."},{"text":"Dry NH₃ with concentrated H₂SO₄.","why":"Reacts; use soda lime."},{"text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature.","why":"Needs concentrated HCl and heat."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Dilute HCl does not react.

Why not the others:
- **A:** False: CaSO₄ coats the lumps and stops it.
- **C:** False: Reacts; use soda lime.
- **D:** False: NH₃ dissolves in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"d","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"d","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Dilute HCl does not react.

Why not the others:
- **B:** False: NH₃ dissolves in water.
- **C:** False: CaSO₄ coats the lumps and stops it.
- **D:** False: Needs concentrated HCl and heat.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Collect NH₃ over water."},{"key":"b","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"CO₂: CaCO₃ + dilute HCl."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"Collect NH₃ over water."},{"key":"b","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"CO₂: CaCO₃ + dilute HCl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.

Why not the others:
- **A:** False: NH₃ dissolves in water.
- **B:** False: CaSO₄ coats the lumps and stops it.
- **C:** False: Reacts; use soda lime.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"H₂: Zn + dilute H₂SO₄."},{"key":"d","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"H₂: Zn + dilute H₂SO₄."},{"key":"d","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Zn + H₂SO₄ → ZnSO₄ + H₂.

Why not the others:
- **A:** False: Needs concentrated HCl and heat.
- **B:** False: NH₃ dissolves in water.
- **D:** False: CaSO₄ coats the lumps and stops it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂: heat KMnO₄."},{"key":"b","text":"H₂: Zn + dilute H₂SO₄."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"Cl₂: MnO₂ + concentrated HCl, heated."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"O₂: heat KMnO₄."},{"key":"b","text":"H₂: Zn + dilute H₂SO₄."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"Cl₂: MnO₂ + concentrated HCl, heated."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Reacts; use soda lime.

Why not the others:
- **A:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.
- **B:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.
- **D:** True: Dilute HCl does not react.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"Cl₂: MnO₂ + concentrated HCl, heated."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"Cl₂: MnO₂ + concentrated HCl, heated."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Dilute HCl does not react.

Why not the others:
- **A:** False: CaSO₄ coats the lumps and stops it.
- **B:** False: Needs concentrated HCl and heat.
- **C:** False: Reacts; use soda lime.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"c","text":"O₂: heat KMnO₄."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"c","text":"O₂: heat KMnO₄."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: NH₃ dissolves in water.

Why not the others:
- **A:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **B:** True: Dilute HCl does not react.
- **C:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"H₂: Zn + dilute H₂SO₄."},{"key":"c","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"d","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"H₂: Zn + dilute H₂SO₄."},{"key":"c","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"d","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: CaSO₄ coats the lumps and stops it.

Why not the others:
- **A:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **B:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.
- **C:** True: Dilute HCl does not react.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂: Zn + dilute H₂SO₄."},{"key":"b","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"c","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"d","text":"Cl₂: MnO₂ + concentrated HCl, heated."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"H₂: Zn + dilute H₂SO₄."},{"key":"b","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"c","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"d","text":"Cl₂: MnO₂ + concentrated HCl, heated."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Reacts; use soda lime.

Why not the others:
- **A:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.
- **C:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **D:** True: Dilute HCl does not react.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"b","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"c","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"d","text":"H₂: Zn + dilute H₂SO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"b","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"c","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"d","text":"H₂: Zn + dilute H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Needs concentrated HCl and heat.

Why not the others:
- **A:** True: Dilute HCl does not react.
- **B:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **D:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"O₂: heat KMnO₄."},{"key":"c","text":"Collect NH₃ over water."},{"key":"d","text":"Dry NH₃ with concentrated H₂SO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"O₂: heat KMnO₄."},{"key":"c","text":"Collect NH₃ over water."},{"key":"d","text":"Dry NH₃ with concentrated H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.

Why not the others:
- **A:** False: Needs concentrated HCl and heat.
- **C:** False: NH₃ dissolves in water.
- **D:** False: Reacts; use soda lime.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂: heat KMnO₄."},{"key":"b","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"c","text":"H₂: Zn + dilute H₂SO₄."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"O₂: heat KMnO₄."},{"key":"b","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"c","text":"H₂: Zn + dilute H₂SO₄."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: NH₃ dissolves in water.

Why not the others:
- **A:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.
- **B:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **C:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"O₂: heat KMnO₄."},{"key":"c","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"d","text":"H₂: Zn + dilute H₂SO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"O₂: heat KMnO₄."},{"key":"c","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"d","text":"H₂: Zn + dilute H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: CaSO₄ coats the lumps and stops it.

Why not the others:
- **B:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.
- **C:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **D:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"c","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"d","text":"O₂: heat KMnO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"c","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"d","text":"O₂: heat KMnO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: CaSO₄ coats the lumps and stops it.

Why not the others:
- **B:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **C:** True: Dilute HCl does not react.
- **D:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"H₂: Zn + dilute H₂SO₄."},{"key":"d","text":"Dry NH₃ with concentrated H₂SO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"H₂: Zn + dilute H₂SO₄."},{"key":"d","text":"Dry NH₃ with concentrated H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Zn + H₂SO₄ → ZnSO₄ + H₂.

Why not the others:
- **A:** False: CaSO₄ coats the lumps and stops it.
- **B:** False: NH₃ dissolves in water.
- **D:** False: Reacts; use soda lime.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"O₂: heat KMnO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"O₂: heat KMnO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.

Why not the others:
- **A:** False: Needs concentrated HCl and heat.
- **B:** False: CaSO₄ coats the lumps and stops it.
- **C:** False: Reacts; use soda lime.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂: Zn + dilute H₂SO₄."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"H₂: Zn + dilute H₂SO₄."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Zn + H₂SO₄ → ZnSO₄ + H₂.

Why not the others:
- **B:** False: NH₃ dissolves in water.
- **C:** False: Reacts; use soda lime.
- **D:** False: Needs concentrated HCl and heat.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"d","text":"CO₂: CaCO₃ + dilute HCl."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"d","text":"CO₂: CaCO₃ + dilute HCl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.

Why not the others:
- **A:** False: Needs concentrated HCl and heat.
- **B:** False: NH₃ dissolves in water.
- **C:** False: CaSO₄ coats the lumps and stops it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂: Zn + dilute H₂SO₄."},{"key":"b","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"c","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"H₂: Zn + dilute H₂SO₄."},{"key":"b","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"c","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: NH₃ dissolves in water.

Why not the others:
- **A:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.
- **B:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **C:** True: Dilute HCl does not react.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"O₂: heat KMnO₄."},{"key":"d","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"O₂: heat KMnO₄."},{"key":"d","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.

Why not the others:
- **A:** False: CaSO₄ coats the lumps and stops it.
- **B:** False: NH₃ dissolves in water.
- **D:** False: Needs concentrated HCl and heat.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂: heat KMnO₄."},{"key":"b","text":"H₂: Zn + dilute H₂SO₄."},{"key":"c","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"d","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"O₂: heat KMnO₄."},{"key":"b","text":"H₂: Zn + dilute H₂SO₄."},{"key":"c","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"d","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Needs concentrated HCl and heat.

Why not the others:
- **A:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.
- **B:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.
- **C:** True: Dilute HCl does not react.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"H₂: Zn + dilute H₂SO₄."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"O₂: heat KMnO₄."},{"key":"d","text":"Cl₂: MnO₂ + concentrated HCl, heated."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"H₂: Zn + dilute H₂SO₄."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"O₂: heat KMnO₄."},{"key":"d","text":"Cl₂: MnO₂ + concentrated HCl, heated."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: NH₃ dissolves in water.

Why not the others:
- **A:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.
- **C:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.
- **D:** True: Dilute HCl does not react.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"H₂: Zn + dilute H₂SO₄."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"b","text":"H₂: Zn + dilute H₂SO₄."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Zn + H₂SO₄ → ZnSO₄ + H₂.

Why not the others:
- **A:** False: Needs concentrated HCl and heat.
- **C:** False: Reacts; use soda lime.
- **D:** False: CaSO₄ coats the lumps and stops it.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₂: heat KMnO₄."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"d","text":"Dry NH₃ with concentrated H₂SO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"O₂: heat KMnO₄."},{"key":"b","text":"Collect NH₃ over water."},{"key":"c","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"d","text":"Dry NH₃ with concentrated H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.

Why not the others:
- **B:** False: NH₃ dissolves in water.
- **C:** False: CaSO₄ coats the lumps and stops it.
- **D:** False: Reacts; use soda lime.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"CO₂: CaCO₃ + dilute HCl."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"b","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"c","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"d","text":"CO₂: CaCO₃ + dilute HCl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.

Why not the others:
- **A:** False: CaSO₄ coats the lumps and stops it.
- **B:** False: Needs concentrated HCl and heat.
- **C:** False: Reacts; use soda lime.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"c","text":"Collect NH₃ over water."},{"key":"d","text":"Dry NH₃ with concentrated H₂SO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"c","text":"Collect NH₃ over water."},{"key":"d","text":"Dry NH₃ with concentrated H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.

Why not the others:
- **B:** False: Needs concentrated HCl and heat.
- **C:** False: NH₃ dissolves in water.
- **D:** False: Reacts; use soda lime.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"b","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"c","text":"O₂: heat KMnO₄."},{"key":"d","text":"H₂: Zn + dilute H₂SO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"b","text":"CO₂: CaCO₃ + dilute H₂SO₄ (keeps going steadily)."},{"key":"c","text":"O₂: heat KMnO₄."},{"key":"d","text":"H₂: Zn + dilute H₂SO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: CaSO₄ coats the lumps and stops it.

Why not the others:
- **A:** True: Dilute HCl does not react.
- **C:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.
- **D:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about preparing gases in the lab is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"b","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"c","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about preparing gases in the lab is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"b","text":"Dry NH₃ with concentrated H₂SO₄."},{"key":"c","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"d","text":"Collect NH₃ over water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Dilute HCl does not react.

Why not the others:
- **B:** False: Reacts; use soda lime.
- **C:** False: Needs concentrated HCl and heat.
- **D:** False: NH₃ dissolves in water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"c","text":"H₂: Zn + dilute H₂SO₄."},{"key":"d","text":"O₂: heat KMnO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"c","text":"H₂: Zn + dilute H₂SO₄."},{"key":"d","text":"O₂: heat KMnO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Needs concentrated HCl and heat.

Why not the others:
- **A:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **C:** True: Zn + H₂SO₄ → ZnSO₄ + H₂.
- **D:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"c","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"d","text":"O₂: heat KMnO₄."}]$j$::jsonb, 'engine:C4.2.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"CO₂: CaCO₃ + dilute HCl."},{"key":"b","text":"Cl₂: MnO₂ + concentrated HCl, heated."},{"key":"c","text":"Cl₂ can be made from MnO₂ and DILUTE HCl at room temperature."},{"key":"d","text":"O₂: heat KMnO₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Needs concentrated HCl and heat.

Why not the others:
- **A:** True: CaCO₃ + 2HCl → CaCl₂ + H₂O + CO₂.
- **B:** True: Dilute HCl does not react.
- **D:** True: 2KMnO₄ → K₂MnO₄ + MnO₂ + O₂.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.3.q001', pg_temp.tid('csca_chem', 4, 3), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C4.3.q001","topic":"C4.3","level":1,"stems":["Which method separates sand from salt water?"],"options":["filtration","distillation","evaporation only","extraction"],"answer":0,"why_wrong":{"1":"Distillation separates liquids by boiling point.","2":"Evaporation leaves sand AND salt together.","3":"Extraction uses a second solvent."},"explanation":["Filtration removes an insoluble solid from a liquid."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.3.p001', pg_temp.tid('csca_chem', 4, 3), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.3.p001","topic":"C4.3","level":2,"stems":{"pick_true":["Which separation method is matched correctly?"],"pick_false":["Which separation method is NOT matched correctly?"]},"true":[{"text":"Ethanol from water — distillation.","why":"Different boiling points."},{"text":"Iodine from iodine water — extraction with CCl₄.","why":"I₂ is much more soluble in CCl₄."},{"text":"Oil from water — separating funnel.","why":"Immiscible liquids."},{"text":"KNO₃ from a little NaCl — crystallisation by cooling.","why":"KNO₃'s solubility changes a lot with T."}],"false":[{"text":"Iodine from iodine water — extraction with ethanol.","why":"Ethanol mixes with water."},{"text":"Ethanol from water — filtration.","why":"Both are liquids that mix."},{"text":"Salt from salt water — distillation then keep the distillate.","why":"The salt stays behind; evaporate."},{"text":"Oil from water — filtration.","why":"Use a separating funnel."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oil from water — filtration."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with ethanol."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Oil from water — filtration."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with ethanol."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Immiscible liquids.

Why not the others:
- **A:** False: Use a separating funnel.
- **B:** False: The salt stays behind; evaporate.
- **D:** False: Ethanol mixes with water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Salt from salt water — distillation then keep the distillate."},{"key":"b","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Salt from salt water — distillation then keep the distillate."},{"key":"b","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: The salt stays behind; evaporate.

Why not the others:
- **B:** True: I₂ is much more soluble in CCl₄.
- **C:** True: Different boiling points.
- **D:** True: KNO₃'s solubility changes a lot with T.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oil from water — filtration."},{"key":"b","text":"Iodine from iodine water — extraction with ethanol."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"Ethanol from water — filtration."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Oil from water — filtration."},{"key":"b","text":"Iodine from iodine water — extraction with ethanol."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"Ethanol from water — filtration."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: I₂ is much more soluble in CCl₄.

Why not the others:
- **A:** False: Use a separating funnel.
- **B:** False: Ethanol mixes with water.
- **D:** False: Both are liquids that mix.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with ethanol."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with ethanol."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ethanol mixes with water.

Why not the others:
- **A:** True: I₂ is much more soluble in CCl₄.
- **B:** True: KNO₃'s solubility changes a lot with T.
- **C:** True: Immiscible liquids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"b","text":"Iodine from iodine water — extraction with ethanol."},{"key":"c","text":"Oil from water — filtration."},{"key":"d","text":"Ethanol from water — filtration."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"b","text":"Iodine from iodine water — extraction with ethanol."},{"key":"c","text":"Oil from water — filtration."},{"key":"d","text":"Ethanol from water — filtration."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: KNO₃'s solubility changes a lot with T.

Why not the others:
- **B:** False: Ethanol mixes with water.
- **C:** False: Use a separating funnel.
- **D:** False: Both are liquids that mix.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oil from water — separating funnel."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Iodine from iodine water — extraction with ethanol."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Oil from water — separating funnel."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Iodine from iodine water — extraction with ethanol."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Immiscible liquids.

Why not the others:
- **B:** False: Both are liquids that mix.
- **C:** False: Ethanol mixes with water.
- **D:** False: The salt stays behind; evaporate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Salt from salt water — distillation then keep the distillate."},{"key":"b","text":"Oil from water — filtration."},{"key":"c","text":"Ethanol from water — filtration."},{"key":"d","text":"Oil from water — separating funnel."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Salt from salt water — distillation then keep the distillate."},{"key":"b","text":"Oil from water — filtration."},{"key":"c","text":"Ethanol from water — filtration."},{"key":"d","text":"Oil from water — separating funnel."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Immiscible liquids.

Why not the others:
- **A:** False: The salt stays behind; evaporate.
- **B:** False: Use a separating funnel.
- **C:** False: Both are liquids that mix.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with ethanol."},{"key":"b","text":"Oil from water — filtration."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with ethanol."},{"key":"b","text":"Oil from water — filtration."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: I₂ is much more soluble in CCl₄.

Why not the others:
- **A:** False: Ethanol mixes with water.
- **B:** False: Use a separating funnel.
- **D:** False: The salt stays behind; evaporate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol from water — filtration."},{"key":"b","text":"Ethanol from water — distillation."},{"key":"c","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"d","text":"Oil from water — separating funnel."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol from water — filtration."},{"key":"b","text":"Ethanol from water — distillation."},{"key":"c","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"d","text":"Oil from water — separating funnel."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Both are liquids that mix.

Why not the others:
- **B:** True: Different boiling points.
- **C:** True: KNO₃'s solubility changes a lot with T.
- **D:** True: Immiscible liquids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with ethanol."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Ethanol from water — filtration."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with ethanol."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Ethanol from water — filtration."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: KNO₃'s solubility changes a lot with T.

Why not the others:
- **A:** False: Ethanol mixes with water.
- **B:** False: The salt stays behind; evaporate.
- **C:** False: Both are liquids that mix.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with ethanol."},{"key":"b","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with ethanol."},{"key":"b","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Ethanol mixes with water.

Why not the others:
- **B:** True: I₂ is much more soluble in CCl₄.
- **C:** True: Different boiling points.
- **D:** True: KNO₃'s solubility changes a lot with T.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with ethanol."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with ethanol."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Different boiling points.

Why not the others:
- **A:** False: Ethanol mixes with water.
- **B:** False: Both are liquids that mix.
- **D:** False: The salt stays behind; evaporate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oil from water — filtration."},{"key":"b","text":"Iodine from iodine water — extraction with ethanol."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Oil from water — filtration."},{"key":"b","text":"Iodine from iodine water — extraction with ethanol."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Different boiling points.

Why not the others:
- **A:** False: Use a separating funnel.
- **B:** False: Ethanol mixes with water.
- **D:** False: The salt stays behind; evaporate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oil from water — separating funnel."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"Iodine from iodine water — extraction with ethanol."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Oil from water — separating funnel."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"Iodine from iodine water — extraction with ethanol."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ethanol mixes with water.

Why not the others:
- **A:** True: Immiscible liquids.
- **B:** True: KNO₃'s solubility changes a lot with T.
- **C:** True: Different boiling points.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Iodine from iodine water — extraction with ethanol."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with CCl₄."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Iodine from iodine water — extraction with ethanol."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with CCl₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Ethanol mixes with water.

Why not the others:
- **A:** True: Different boiling points.
- **C:** True: Immiscible liquids.
- **D:** True: I₂ is much more soluble in CCl₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with CCl₄."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with CCl₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Both are liquids that mix.

Why not the others:
- **A:** True: Different boiling points.
- **C:** True: Immiscible liquids.
- **D:** True: I₂ is much more soluble in CCl₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Oil from water — filtration."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Oil from water — filtration."},{"key":"d","text":"Salt from salt water — distillation then keep the distillate."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: KNO₃'s solubility changes a lot with T.

Why not the others:
- **B:** False: Both are liquids that mix.
- **C:** False: Use a separating funnel.
- **D:** False: The salt stays behind; evaporate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oil from water — separating funnel."},{"key":"b","text":"Oil from water — filtration."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Oil from water — separating funnel."},{"key":"b","text":"Oil from water — filtration."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Use a separating funnel.

Why not the others:
- **A:** True: Immiscible liquids.
- **C:** True: I₂ is much more soluble in CCl₄.
- **D:** True: KNO₃'s solubility changes a lot with T.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Oil from water — separating funnel."},{"key":"c","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"d","text":"Oil from water — filtration."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Oil from water — separating funnel."},{"key":"c","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"d","text":"Oil from water — filtration."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Use a separating funnel.

Why not the others:
- **A:** True: Different boiling points.
- **B:** True: Immiscible liquids.
- **C:** True: KNO₃'s solubility changes a lot with T.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"KNO₃ from a little NaCl — crystallisation by cooling."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The salt stays behind; evaporate.

Why not the others:
- **A:** True: Different boiling points.
- **C:** True: Immiscible liquids.
- **D:** True: KNO₃'s solubility changes a lot with T.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"Ethanol from water — distillation."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Oil from water — filtration."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"Ethanol from water — distillation."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Oil from water — filtration."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Use a separating funnel.

Why not the others:
- **A:** True: I₂ is much more soluble in CCl₄.
- **B:** True: Different boiling points.
- **C:** True: Immiscible liquids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Salt from salt water — distillation then keep the distillate."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"Oil from water — filtration."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Salt from salt water — distillation then keep the distillate."},{"key":"b","text":"Ethanol from water — filtration."},{"key":"c","text":"Ethanol from water — distillation."},{"key":"d","text":"Oil from water — filtration."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Different boiling points.

Why not the others:
- **A:** False: The salt stays behind; evaporate.
- **B:** False: Both are liquids that mix.
- **D:** False: Use a separating funnel.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Oil from water — filtration."},{"key":"c","text":"Iodine from iodine water — extraction with ethanol."},{"key":"d","text":"Ethanol from water — filtration."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Oil from water — filtration."},{"key":"c","text":"Iodine from iodine water — extraction with ethanol."},{"key":"d","text":"Ethanol from water — filtration."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Different boiling points.

Why not the others:
- **B:** False: Use a separating funnel.
- **C:** False: Ethanol mixes with water.
- **D:** False: Both are liquids that mix.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Oil from water — filtration."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Ethanol from water — filtration."},{"key":"d","text":"Iodine from iodine water — extraction with CCl₄."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Oil from water — filtration."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Ethanol from water — filtration."},{"key":"d","text":"Iodine from iodine water — extraction with CCl₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: I₂ is much more soluble in CCl₄.

Why not the others:
- **A:** False: Use a separating funnel.
- **B:** False: The salt stays behind; evaporate.
- **C:** False: Both are liquids that mix.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Iodine from iodine water — extraction with ethanol."},{"key":"d","text":"Ethanol from water — filtration."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Iodine from iodine water — extraction with ethanol."},{"key":"d","text":"Ethanol from water — filtration."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: I₂ is much more soluble in CCl₄.

Why not the others:
- **B:** False: The salt stays behind; evaporate.
- **C:** False: Ethanol mixes with water.
- **D:** False: Both are liquids that mix.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol from water — filtration."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"Oil from water — separating funnel."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol from water — filtration."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"Oil from water — separating funnel."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Both are liquids that mix.

Why not the others:
- **B:** True: KNO₃'s solubility changes a lot with T.
- **C:** True: I₂ is much more soluble in CCl₄.
- **D:** True: Immiscible liquids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with CCl₄."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Ethanol from water — distillation."},{"key":"b","text":"Salt from salt water — distillation then keep the distillate."},{"key":"c","text":"Oil from water — separating funnel."},{"key":"d","text":"Iodine from iodine water — extraction with CCl₄."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The salt stays behind; evaporate.

Why not the others:
- **A:** True: Different boiling points.
- **C:** True: Immiscible liquids.
- **D:** True: I₂ is much more soluble in CCl₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Ethanol from water — filtration."},{"key":"d","text":"Ethanol from water — distillation."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Ethanol from water — filtration."},{"key":"d","text":"Ethanol from water — distillation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Both are liquids that mix.

Why not the others:
- **A:** True: I₂ is much more soluble in CCl₄.
- **B:** True: KNO₃'s solubility changes a lot with T.
- **D:** True: Different boiling points.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Salt from salt water — distillation then keep the distillate."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"Oil from water — separating funnel."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Salt from salt water — distillation then keep the distillate."},{"key":"b","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"c","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"d","text":"Oil from water — separating funnel."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: The salt stays behind; evaporate.

Why not the others:
- **B:** True: KNO₃'s solubility changes a lot with T.
- **C:** True: I₂ is much more soluble in CCl₄.
- **D:** True: Immiscible liquids.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which separation method is NOT matched correctly?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"Ethanol from water — distillation."},{"key":"c","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"d","text":"Oil from water — filtration."}]$j$::jsonb, 'engine:C4.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which separation method is NOT matched correctly?$j$ and x.options = $j$[{"key":"a","text":"Iodine from iodine water — extraction with CCl₄."},{"key":"b","text":"Ethanol from water — distillation."},{"key":"c","text":"KNO₃ from a little NaCl — crystallisation by cooling."},{"key":"d","text":"Oil from water — filtration."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Use a separating funnel.

Why not the others:
- **A:** True: I₂ is much more soluble in CCl₄.
- **B:** True: Different boiling points.
- **C:** True: KNO₃'s solubility changes a lot with T.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.4.q001', pg_temp.tid('csca_chem', 4, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.4.q001","topic":"C4.4","level":2,"stems":["In the Haber process (N₂ + 3H₂ ⇌ 2NH₃, exothermic), why is a moderate temperature (~400–500 °C) used?"],"options":["it balances a reasonable rate with an acceptable yield","a high temperature gives the highest yield","the catalyst does not work at all below 500 °C","NH₃ decomposes completely at low temperature"],"answer":0,"why_wrong":{"1":"Higher T LOWERS the yield (exothermic).","2":"The catalyst works better when warm, but that is about rate.","3":"Low T favours NH₃."},"explanation":["Low T: better yield but too slow. Compromise temperature + iron catalyst + high pressure."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.4.p001', pg_temp.tid('csca_chem', 4, 4), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.4.p001","topic":"C4.4","level":2,"stems":{"pick_true":["Which statement about industrial chemistry is correct?"],"pick_false":["Which statement is NOT correct?"]},"true":[{"text":"In the Haber process unreacted N₂ and H₂ are recycled.","why":"Raises the overall yield."},{"text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process.","why":"2SO₂ + O₂ ⇌ 2SO₃."},{"text":"SO₃ is absorbed in 98% H₂SO₄ rather than water.","why":"Water makes an acid mist."},{"text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH.","why":"2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂."}],"false":[{"text":"A catalyst in the Haber process increases the equilibrium yield of NH₃.","why":"It only increases the rate."},{"text":"High temperature increases the equilibrium yield of NH₃.","why":"The forward reaction is exothermic."},{"text":"SO₃ is absorbed in pure water in the contact process.","why":"Forms an acid mist; use 98% H₂SO₄."},{"text":"Lower pressure favours NH₃ formation.","why":"4 → 2 gas moles: higher pressure favours NH₃."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Raises the overall yield.

Why not the others:
- **A:** False: Forms an acid mist; use 98% H₂SO₄.
- **C:** False: The forward reaction is exothermic.
- **D:** False: It only increases the rate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2SO₂ + O₂ ⇌ 2SO₃.

Why not the others:
- **A:** False: Forms an acid mist; use 98% H₂SO₄.
- **B:** False: The forward reaction is exothermic.
- **C:** False: 4 → 2 gas moles: higher pressure favours NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"c","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"d","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"c","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"d","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Water makes an acid mist.

Why not the others:
- **A:** False: The forward reaction is exothermic.
- **B:** False: Forms an acid mist; use 98% H₂SO₄.
- **C:** False: It only increases the rate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"c","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"c","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Forms an acid mist; use 98% H₂SO₄.

Why not the others:
- **A:** True: 2SO₂ + O₂ ⇌ 2SO₃.
- **B:** True: Water makes an acid mist.
- **D:** True: Raises the overall yield.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"d","text":"SO₃ is absorbed in pure water in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"d","text":"SO₃ is absorbed in pure water in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Forms an acid mist; use 98% H₂SO₄.

Why not the others:
- **A:** True: 2SO₂ + O₂ ⇌ 2SO₃.
- **B:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.
- **C:** True: Raises the overall yield.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"High temperature increases the equilibrium yield of NH₃."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"High temperature increases the equilibrium yield of NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Water makes an acid mist.

Why not the others:
- **B:** False: It only increases the rate.
- **C:** False: 4 → 2 gas moles: higher pressure favours NH₃.
- **D:** False: The forward reaction is exothermic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Raises the overall yield.

Why not the others:
- **A:** False: The forward reaction is exothermic.
- **B:** False: Forms an acid mist; use 98% H₂SO₄.
- **C:** False: 4 → 2 gas moles: higher pressure favours NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"Lower pressure favours NH₃ formation."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"Lower pressure favours NH₃ formation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.

Why not the others:
- **A:** False: Forms an acid mist; use 98% H₂SO₄.
- **C:** False: The forward reaction is exothermic.
- **D:** False: 4 → 2 gas moles: higher pressure favours NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Raises the overall yield.

Why not the others:
- **A:** False: Forms an acid mist; use 98% H₂SO₄.
- **C:** False: 4 → 2 gas moles: higher pressure favours NH₃.
- **D:** False: It only increases the rate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"High temperature increases the equilibrium yield of NH₃."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"High temperature increases the equilibrium yield of NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2SO₂ + O₂ ⇌ 2SO₃.

Why not the others:
- **B:** False: It only increases the rate.
- **C:** False: 4 → 2 gas moles: higher pressure favours NH₃.
- **D:** False: The forward reaction is exothermic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"Lower pressure favours NH₃ formation."},{"key":"c","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"Lower pressure favours NH₃ formation."},{"key":"c","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Raises the overall yield.

Why not the others:
- **A:** False: The forward reaction is exothermic.
- **B:** False: 4 → 2 gas moles: higher pressure favours NH₃.
- **C:** False: It only increases the rate.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: The forward reaction is exothermic.

Why not the others:
- **A:** True: Water makes an acid mist.
- **B:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.
- **D:** True: Raises the overall yield.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"Lower pressure favours NH₃ formation."},{"key":"c","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"Lower pressure favours NH₃ formation."},{"key":"c","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"d","text":"In the Haber process unreacted N₂ and H₂ are recycled."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 4 → 2 gas moles: higher pressure favours NH₃.

Why not the others:
- **A:** True: Water makes an acid mist.
- **C:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.
- **D:** True: Raises the overall yield.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"b","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"c","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"d","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"b","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"c","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"d","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It only increases the rate.

Why not the others:
- **A:** True: Raises the overall yield.
- **B:** True: Water makes an acid mist.
- **C:** True: 2SO₂ + O₂ ⇌ 2SO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"d","text":"SO₃ is absorbed in pure water in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"d","text":"SO₃ is absorbed in pure water in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.

Why not the others:
- **A:** False: The forward reaction is exothermic.
- **B:** False: It only increases the rate.
- **D:** False: Forms an acid mist; use 98% H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lower pressure favours NH₃ formation."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"Lower pressure favours NH₃ formation."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.

Why not the others:
- **A:** False: 4 → 2 gas moles: higher pressure favours NH₃.
- **B:** False: It only increases the rate.
- **C:** False: The forward reaction is exothermic.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"b","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Water makes an acid mist.

Why not the others:
- **A:** False: The forward reaction is exothermic.
- **B:** False: Forms an acid mist; use 98% H₂SO₄.
- **C:** False: 4 → 2 gas moles: higher pressure favours NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"Lower pressure favours NH₃ formation."},{"key":"d","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Water makes an acid mist.

Why not the others:
- **A:** False: Forms an acid mist; use 98% H₂SO₄.
- **B:** False: It only increases the rate.
- **C:** False: 4 → 2 gas moles: higher pressure favours NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lower pressure favours NH₃ formation."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"d","text":"SO₃ is absorbed in pure water in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"Lower pressure favours NH₃ formation."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"d","text":"SO₃ is absorbed in pure water in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.

Why not the others:
- **A:** False: 4 → 2 gas moles: higher pressure favours NH₃.
- **C:** False: It only increases the rate.
- **D:** False: Forms an acid mist; use 98% H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"b","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"b","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: The forward reaction is exothermic.

Why not the others:
- **A:** True: Raises the overall yield.
- **B:** True: 2SO₂ + O₂ ⇌ 2SO₃.
- **D:** True: Water makes an acid mist.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"b","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"b","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"c","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: The forward reaction is exothermic.

Why not the others:
- **A:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.
- **B:** True: Raises the overall yield.
- **D:** True: 2SO₂ + O₂ ⇌ 2SO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"b","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"c","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: It only increases the rate.

Why not the others:
- **B:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.
- **C:** True: Raises the overall yield.
- **D:** True: 2SO₂ + O₂ ⇌ 2SO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"c","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"d","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"c","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"d","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Forms an acid mist; use 98% H₂SO₄.

Why not the others:
- **A:** True: Water makes an acid mist.
- **C:** True: Raises the overall yield.
- **D:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"Lower pressure favours NH₃ formation."},{"key":"c","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"d","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"b","text":"Lower pressure favours NH₃ formation."},{"key":"c","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"d","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: 4 → 2 gas moles: higher pressure favours NH₃.

Why not the others:
- **A:** True: Water makes an acid mist.
- **C:** True: 2SO₂ + O₂ ⇌ 2SO₃.
- **D:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"b","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"c","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"b","text":"High temperature increases the equilibrium yield of NH₃."},{"key":"c","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: 2SO₂ + O₂ ⇌ 2SO₃.

Why not the others:
- **A:** False: It only increases the rate.
- **B:** False: The forward reaction is exothermic.
- **C:** False: Forms an acid mist; use 98% H₂SO₄.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about industrial chemistry is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"d","text":"Lower pressure favours NH₃ formation."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about industrial chemistry is correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"d","text":"Lower pressure favours NH₃ formation."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2SO₂ + O₂ ⇌ 2SO₃.

Why not the others:
- **B:** False: It only increases the rate.
- **C:** False: Forms an acid mist; use 98% H₂SO₄.
- **D:** False: 4 → 2 gas moles: higher pressure favours NH₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"b","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."},{"key":"c","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It only increases the rate.

Why not the others:
- **A:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.
- **C:** True: Water makes an acid mist.
- **D:** True: 2SO₂ + O₂ ⇌ 2SO₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"c","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"d","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."},{"key":"b","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"c","text":"SO₃ is absorbed in pure water in the contact process."},{"key":"d","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Forms an acid mist; use 98% H₂SO₄.

Why not the others:
- **A:** True: 2SO₂ + O₂ ⇌ 2SO₃.
- **B:** True: Water makes an acid mist.
- **D:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"b","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"c","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"d","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"b","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"c","text":"Chlor-alkali electrolysis of brine gives Cl₂, H₂ and NaOH."},{"key":"d","text":"A catalyst in the Haber process increases the equilibrium yield of NH₃."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: It only increases the rate.

Why not the others:
- **A:** True: Raises the overall yield.
- **B:** True: Water makes an acid mist.
- **C:** True: 2NaCl + 2H₂O → 2NaOH + H₂ + Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Lower pressure favours NH₃ formation."},{"key":"b","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"c","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb, 'engine:C4.4.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Lower pressure favours NH₃ formation."},{"key":"b","text":"In the Haber process unreacted N₂ and H₂ are recycled."},{"key":"c","text":"SO₃ is absorbed in 98% H₂SO₄ rather than water."},{"key":"d","text":"SO₂ is oxidised to SO₃ over V₂O₅ in the contact process."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: 4 → 2 gas moles: higher pressure favours NH₃.

Why not the others:
- **B:** True: Raises the overall yield.
- **C:** True: Water makes an acid mist.
- **D:** True: 2SO₂ + O₂ ⇌ 2SO₃.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.q003', pg_temp.tid('csca_chem', 1, 1), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C1.1.q003","topic":"C1.1","level":1,"stems":["Which of these is a colloid?"],"options":["fog","salt water","copper sulfate solution","muddy water"],"answer":0,"why_wrong":{"1":"A solution: particles < 1 nm.","2":"A solution.","3":"A suspension: particles > 100 nm settle."},"explanation":["Fog (water droplets in air) is a colloid: it shows the Tyndall effect."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.q004', pg_temp.tid('csca_chem', 1, 1), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C1.1.q004","topic":"C1.1","level":2,"stems":["Which group contains an element, a compound and a mixture, in that order?"],"options":["N₂, CO₂, air","O₃, O₂, H₂O","Fe, steel, NaCl","H₂O, NaCl, HCl(aq)"],"answer":0,"why_wrong":{"1":"O₃ and O₂ are both elements; water is a compound.","2":"Steel is a mixture, NaCl is a compound (order wrong).","3":"H₂O is a compound, not an element."},"explanation":["N₂ element, CO₂ compound, air mixture."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group contains an element, a compound and a mixture, in that order?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"O₃, O₂, H₂O"},{"key":"b","text":"H₂O, NaCl, HCl(aq)"},{"key":"c","text":"N₂, CO₂, air"},{"key":"d","text":"Fe, steel, NaCl"}]$j$::jsonb, 'engine:C1.1.q004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group contains an element, a compound and a mixture, in that order?$j$ and x.options = $j$[{"key":"a","text":"O₃, O₂, H₂O"},{"key":"b","text":"H₂O, NaCl, HCl(aq)"},{"key":"c","text":"N₂, CO₂, air"},{"key":"d","text":"Fe, steel, NaCl"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N₂ element, CO₂ compound, air mixture.

Why not the others:
- **A:** O₃ and O₂ are both elements; water is a compound.
- **B:** H₂O is a compound, not an element.
- **D:** Steel is a mixture, NaCl is a compound (order wrong).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.1.p002', pg_temp.tid('csca_chem', 1, 1), 'statement_pool', 1, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.1.p002","topic":"C1.1","level":1,"stems":{"pick_true":["Which process involves a chemical change?"],"pick_false":["Which process involves only a physical change?"]},"true":[{"text":"Burning coal","why":"New substances CO₂ and H₂O form."},{"text":"Fermenting grain to make alcohol","why":"Ethanol forms."},{"text":"Iron rusting","why":"Iron oxide forms."},{"text":"Milk turning sour","why":"Lactic acid forms."},{"text":"Photosynthesis","why":"CO₂ + H₂O → glucose + O₂."}],"false":[{"text":"Distilling sea water","why":"Water just evaporates and condenses."},{"text":"Dry ice subliming","why":"Change of state only."},{"text":"Dissolving sugar in water","why":"No new substance."},{"text":"Cutting a copper wire","why":"Shape change only."},{"text":"Liquefying air","why":"State change only."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.q003', pg_temp.tid('csca_chem', 1, 2), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C1.2.q003","topic":"C1.2","level":1,"stems":["What is the oxidation number of N in NH₄⁺?"],"options":["−3","+3","+5","−4"],"answer":0,"why_wrong":{"1":"Sum = +1: x + 4(+1) = +1 → x = −3.","2":"+5 is N in HNO₃.","3":"The total charge is +1, not 0."},"explanation":["x + 4 = +1 → x = −3."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$What is the oxidation number of N in NH₄⁺?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"+5"},{"key":"b","text":"+3"},{"key":"c","text":"−3"},{"key":"d","text":"−4"}]$j$::jsonb, 'engine:C1.2.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$What is the oxidation number of N in NH₄⁺?$j$ and x.options = $j$[{"key":"a","text":"+5"},{"key":"b","text":"+3"},{"key":"c","text":"−3"},{"key":"d","text":"−4"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$x + 4 = +1 → x = −3.

Why not the others:
- **A:** +5 is N in HNO₃.
- **B:** Sum = +1: x + 4(+1) = +1 → x = −3.
- **D:** The total charge is +1, not 0.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.t002', pg_temp.tid('csca_chem', 1, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.2.t002","topic":"C1.2","level":2,"contexts":[{"sp":"KMnO₄","el":"Mn","v":7},{"sp":"K₂Cr₂O₇","el":"Cr","v":6},{"sp":"NaClO","el":"Cl","v":1},{"sp":"KClO₃","el":"Cl","v":5},{"sp":"Na₂S₂O₃","el":"S","v":2},{"sp":"H₂O₂","el":"O","v":-1},{"sp":"NaH","el":"H","v":-1},{"sp":"HNO₂","el":"N","v":3},{"sp":"Na₂SO₃","el":"S","v":4}],"variants":[{"stems":["What is the oxidation number of {el} in {sp}?"],"answer":"v","format":"int","distractors":[{"expr":"-v","why":"Check the sign: K, Na, H are +1 and O is −2 (except in peroxides)."},{"expr":"v+1","why":"Add up all the other atoms carefully, then make the total equal the charge."},{"expr":"v+3","why":"Every O counts −2 (−1 in peroxides); count them all."}],"solution":["Known: Na/K/H +1, O −2 (peroxide O −1, metal hydride H −1).","Sum of oxidation numbers = 0 → {el} = {v}."]}],"concept":["Sum of oxidation numbers = overall charge."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.2.q004', pg_temp.tid('csca_chem', 1, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C1.2.q004","topic":"C1.2","level":2,"stems":["Which is the correct ionic equation for CaCO₃ reacting with dilute hydrochloric acid?"],"options":["CaCO₃ + 2H⁺ → Ca²⁺ + CO₂↑ + H₂O","CO₃²⁻ + 2H⁺ → CO₂↑ + H₂O","CaCO₃ + 2HCl → Ca²⁺ + 2Cl⁻ + CO₂ + H₂O","Ca²⁺ + CO₃²⁻ + 2H⁺ → CaCO₃ + H₂"],"answer":0,"why_wrong":{"1":"CaCO₃ is insoluble: keep it as a formula.","2":"HCl is strong: write it as H⁺ (Cl⁻ is a spectator).","3":"Nonsense products."},"explanation":["Insoluble solids stay as formulas; spectator ions are left out."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which is the correct ionic equation for CaCO₃ reacting with dilute hydrochloric acid?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CO₃²⁻ + 2H⁺ → CO₂↑ + H₂O"},{"key":"b","text":"CaCO₃ + 2H⁺ → Ca²⁺ + CO₂↑ + H₂O"},{"key":"c","text":"CaCO₃ + 2HCl → Ca²⁺ + 2Cl⁻ + CO₂ + H₂O"},{"key":"d","text":"Ca²⁺ + CO₃²⁻ + 2H⁺ → CaCO₃ + H₂"}]$j$::jsonb, 'engine:C1.2.q004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which is the correct ionic equation for CaCO₃ reacting with dilute hydrochloric acid?$j$ and x.options = $j$[{"key":"a","text":"CO₃²⁻ + 2H⁺ → CO₂↑ + H₂O"},{"key":"b","text":"CaCO₃ + 2H⁺ → Ca²⁺ + CO₂↑ + H₂O"},{"key":"c","text":"CaCO₃ + 2HCl → Ca²⁺ + 2Cl⁻ + CO₂ + H₂O"},{"key":"d","text":"Ca²⁺ + CO₃²⁻ + 2H⁺ → CaCO₃ + H₂"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Insoluble solids stay as formulas; spectator ions are left out.

Why not the others:
- **A:** CaCO₃ is insoluble: keep it as a formula.
- **C:** HCl is strong: write it as H⁺ (Cl⁻ is a spectator).
- **D:** Nonsense products.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.t004', pg_temp.tid('csca_chem', 1, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.3.t004","topic":"C1.3","level":2,"vars":{"c1":{"set":[2,4,5,6,10,12,18]},"V1":{"set":[10,20,25,50]},"V2":{"set":[100,200,250,500]}},"derived":{"c2":"c1*V1/V2"},"constraints":["nice(c2, 'dec2')","c2 >= 0.1"],"variants":[{"stems":["{V1} mL of {c1} mol/L H₂SO₄ is diluted with water to {V2} mL. What is the new concentration?"],"answer":"c2","unit":"mol/L","format":"dec2","distractors":[{"expr":"c1*V2/V1","why":"Dilution makes it weaker: c₂ = c₁V₁/V₂."},{"expr":"c1*V1/(V1+V2)","why":"The FINAL volume is {V2} mL (not {V1} + {V2})."},{"expr":"2*c1*V1/V2","why":"This asks for c(H₂SO₄), not c(H⁺)."}],"solution":["Moles do not change: c₁V₁ = c₂V₂.","c₂ = {c1} × {V1}/{V2} = {c2} mol/L."]}],"concept":["Dilution: c₁V₁ = c₂V₂."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.t005', pg_temp.tid('csca_chem', 1, 3), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C1.3.t005","topic":"C1.3","level":3,"vars":{"a":{"set":[0.01,0.1]},"V1":{"set":[55,110,220]}},"derived":{"V2":"V1*9/11","ex":"a*(V1-V2)/(V1+V2)","ph":"-lg(a*(V1-V2)/(V1+V2))"},"variants":[{"stems":["{V1} mL of {a} mol/L HCl is mixed with {V2} mL of {a} mol/L NaOH. What is the pH of the mixture (25 °C)?"],"answer":"ph","format":"int","distractors":[{"expr":"7","why":"The acid is in excess ({V1} > {V2} mL)."},{"expr":"-lg(a)","why":"Subtract the H⁺ used up and divide by the TOTAL volume."},{"expr":"14-ph","why":"Acid is in excess, so pH < 7."}],"solution":["Excess H⁺ = {a} × ({V1} − {V2}) mmol in {=V1+V2} mL.","[H⁺] = {=ex|sci} mol/L → pH = {ph}."]}],"concept":["Strong acid + strong base: find the excess, divide by the total volume."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$55 mL of 0.01 mol/L HCl is mixed with 45 mL of 0.01 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"11"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C1.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$55 mL of 0.01 mol/L HCl is mixed with 45 mL of 0.01 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"3"},{"key":"c","text":"11"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Excess H⁺ = 0.01 × (55 − 45) mmol in 100 mL.
[H⁺] = $1\times10^{-3}$ mol/L → pH = 3.

Why not the others:
- **A:** The acid is in excess (55 > 45 mL).
- **C:** Acid is in excess, so pH < 7.
- **D:** Subtract the H⁺ used up and divide by the TOTAL volume.

> Strong acid + strong base: find the excess, divide by the total volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 mL of 0.1 mol/L HCl is mixed with 180 mL of 0.1 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"2"},{"key":"c","text":"12"},{"key":"d","text":"1"}]$j$::jsonb, 'engine:C1.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$220 mL of 0.1 mol/L HCl is mixed with 180 mL of 0.1 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"2"},{"key":"c","text":"12"},{"key":"d","text":"1"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Excess H⁺ = 0.1 × (220 − 180) mmol in 400 mL.
[H⁺] = $1\times10^{-2}$ mol/L → pH = 2.

Why not the others:
- **A:** The acid is in excess (220 > 180 mL).
- **C:** Acid is in excess, so pH < 7.
- **D:** Subtract the H⁺ used up and divide by the TOTAL volume.

> Strong acid + strong base: find the excess, divide by the total volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$110 mL of 0.1 mol/L HCl is mixed with 90 mL of 0.1 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"7"},{"key":"d","text":"12"}]$j$::jsonb, 'engine:C1.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$110 mL of 0.1 mol/L HCl is mixed with 90 mL of 0.1 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"1"},{"key":"c","text":"7"},{"key":"d","text":"12"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Excess H⁺ = 0.1 × (110 − 90) mmol in 200 mL.
[H⁺] = $1\times10^{-2}$ mol/L → pH = 2.

Why not the others:
- **B:** Subtract the H⁺ used up and divide by the TOTAL volume.
- **C:** The acid is in excess (110 > 90 mL).
- **D:** Acid is in excess, so pH < 7.

> Strong acid + strong base: find the excess, divide by the total volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$55 mL of 0.1 mol/L HCl is mixed with 45 mL of 0.1 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"7"},{"key":"b","text":"1"},{"key":"c","text":"12"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C1.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$55 mL of 0.1 mol/L HCl is mixed with 45 mL of 0.1 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"7"},{"key":"b","text":"1"},{"key":"c","text":"12"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Excess H⁺ = 0.1 × (55 − 45) mmol in 100 mL.
[H⁺] = $1\times10^{-2}$ mol/L → pH = 2.

Why not the others:
- **A:** The acid is in excess (55 > 45 mL).
- **B:** Subtract the H⁺ used up and divide by the TOTAL volume.
- **C:** Acid is in excess, so pH < 7.

> Strong acid + strong base: find the excess, divide by the total volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$220 mL of 0.01 mol/L HCl is mixed with 180 mL of 0.01 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"11"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"2"}]$j$::jsonb, 'engine:C1.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$220 mL of 0.01 mol/L HCl is mixed with 180 mL of 0.01 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"11"},{"key":"b","text":"3"},{"key":"c","text":"7"},{"key":"d","text":"2"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$Excess H⁺ = 0.01 × (220 − 180) mmol in 400 mL.
[H⁺] = $1\times10^{-3}$ mol/L → pH = 3.

Why not the others:
- **A:** Acid is in excess, so pH < 7.
- **C:** The acid is in excess (220 > 180 mL).
- **D:** Subtract the H⁺ used up and divide by the TOTAL volume.

> Strong acid + strong base: find the excess, divide by the total volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$110 mL of 0.01 mol/L HCl is mixed with 90 mL of 0.01 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2"},{"key":"b","text":"11"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb, 'engine:C1.3.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$110 mL of 0.01 mol/L HCl is mixed with 90 mL of 0.01 mol/L NaOH. What is the pH of the mixture (25 °C)?$j$ and x.options = $j$[{"key":"a","text":"2"},{"key":"b","text":"11"},{"key":"c","text":"7"},{"key":"d","text":"3"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Excess H⁺ = 0.01 × (110 − 90) mmol in 200 mL.
[H⁺] = $1\times10^{-3}$ mol/L → pH = 3.

Why not the others:
- **A:** Subtract the H⁺ used up and divide by the TOTAL volume.
- **B:** Acid is in excess, so pH < 7.
- **C:** The acid is in excess (110 > 90 mL).

> Strong acid + strong base: find the excess, divide by the total volume.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.3.q001', pg_temp.tid('csca_chem', 1, 3), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C1.3.q001","topic":"C1.3","level":2,"stems":["Which solution has the highest [H⁺]?"],"options":["pH = 1","0.01 mol/L HCl","pH = 3","0.1 mol/L CH₃COOH"],"answer":0,"why_wrong":{"1":"pH 2.","2":"Lower [H⁺].","3":"Acetic acid is weak: pH > 1."},"explanation":["pH 1 → [H⁺] = 0.1 mol/L, the largest."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t003', pg_temp.tid('csca_chem', 1, 4), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.4.t003","topic":"C1.4","level":2,"contexts":[{"f":"H₂O","M":18,"a":3},{"f":"CO₂","M":44,"a":3},{"f":"NH₃","M":17,"a":4},{"f":"CH₄","M":16,"a":5},{"f":"H₂SO₄","M":98,"a":7},{"f":"O₂","M":32,"a":2},{"f":"C₂H₅OH","M":46,"a":9}],"vars":{"n":{"set":[0.1,0.2,0.5,1,2]}},"derived":{"m":"n*M","at":"n*a"},"constraints":["nice(m, 'dec1')"],"variants":[{"stems":["How many atoms in total are there in {m} g of {f}?"],"answer_text":"{=at} $N_A$","distractors":[{"text":"{n} $N_A$","why":"That is the number of MOLECULES; each {f} has {a} atoms."},{"text":"{=at*2} $N_A$","why":"{f} has {a} atoms per molecule."},{"text":"{=m*a} $N_A$","why":"Turn grams into moles first: n = m/M."}],"solution":["n = {m}/{M} = {n} mol molecules.","Atoms = {n} × {a} = {=at} mol = {=at} $N_A$."]}],"concept":["Atoms = molecules × atoms per molecule."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 1.8 g of H₂O?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"0.6 $N_A$"},{"key":"b","text":"5.4 $N_A$"},{"key":"c","text":"0.3 $N_A$"},{"key":"d","text":"0.1 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 1.8 g of H₂O?$j$ and x.options = $j$[{"key":"a","text":"0.6 $N_A$"},{"key":"b","text":"5.4 $N_A$"},{"key":"c","text":"0.3 $N_A$"},{"key":"d","text":"0.1 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = 1.8/18 = 0.1 mol molecules.
Atoms = 0.1 × 3 = 0.3 mol = 0.3 $N_A$.

Why not the others:
- **A:** H₂O has 3 atoms per molecule.
- **B:** Turn grams into moles first: n = m/M.
- **D:** That is the number of MOLECULES; each H₂O has 3 atoms.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 32 g of CH₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"10 $N_A$"},{"key":"b","text":"2 $N_A$"},{"key":"c","text":"20 $N_A$"},{"key":"d","text":"160 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 32 g of CH₄?$j$ and x.options = $j$[{"key":"a","text":"10 $N_A$"},{"key":"b","text":"2 $N_A$"},{"key":"c","text":"20 $N_A$"},{"key":"d","text":"160 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n = 32/16 = 2 mol molecules.
Atoms = 2 × 5 = 10 mol = 10 $N_A$.

Why not the others:
- **B:** That is the number of MOLECULES; each CH₄ has 5 atoms.
- **C:** CH₄ has 5 atoms per molecule.
- **D:** Turn grams into moles first: n = m/M.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 98 g of H₂SO₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"7 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"14 $N_A$"},{"key":"d","text":"686 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 98 g of H₂SO₄?$j$ and x.options = $j$[{"key":"a","text":"7 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"14 $N_A$"},{"key":"d","text":"686 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n = 98/98 = 1 mol molecules.
Atoms = 1 × 7 = 7 mol = 7 $N_A$.

Why not the others:
- **B:** That is the number of MOLECULES; each H₂SO₄ has 7 atoms.
- **C:** H₂SO₄ has 7 atoms per molecule.
- **D:** Turn grams into moles first: n = m/M.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 88 g of CO₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"12 $N_A$"},{"key":"b","text":"264 $N_A$"},{"key":"c","text":"2 $N_A$"},{"key":"d","text":"6 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 88 g of CO₂?$j$ and x.options = $j$[{"key":"a","text":"12 $N_A$"},{"key":"b","text":"264 $N_A$"},{"key":"c","text":"2 $N_A$"},{"key":"d","text":"6 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = 88/44 = 2 mol molecules.
Atoms = 2 × 3 = 6 mol = 6 $N_A$.

Why not the others:
- **A:** CO₂ has 3 atoms per molecule.
- **B:** Turn grams into moles first: n = m/M.
- **C:** That is the number of MOLECULES; each CO₂ has 3 atoms.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 9.2 g of C₂H₅OH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"82.8 $N_A$"},{"key":"b","text":"1.8 $N_A$"},{"key":"c","text":"3.6 $N_A$"},{"key":"d","text":"0.2 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 9.2 g of C₂H₅OH?$j$ and x.options = $j$[{"key":"a","text":"82.8 $N_A$"},{"key":"b","text":"1.8 $N_A$"},{"key":"c","text":"3.6 $N_A$"},{"key":"d","text":"0.2 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 9.2/46 = 0.2 mol molecules.
Atoms = 0.2 × 9 = 1.8 mol = 1.8 $N_A$.

Why not the others:
- **A:** Turn grams into moles first: n = m/M.
- **C:** C₂H₅OH has 9 atoms per molecule.
- **D:** That is the number of MOLECULES; each C₂H₅OH has 9 atoms.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 16 g of O₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"32 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 16 g of O₂?$j$ and x.options = $j$[{"key":"a","text":"2 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"32 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 16/32 = 0.5 mol molecules.
Atoms = 0.5 × 2 = 1 mol = 1 $N_A$.

Why not the others:
- **A:** O₂ has 2 atoms per molecule.
- **C:** That is the number of MOLECULES; each O₂ has 2 atoms.
- **D:** Turn grams into moles first: n = m/M.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 16 g of CH₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"80 $N_A$"},{"key":"b","text":"5 $N_A$"},{"key":"c","text":"10 $N_A$"},{"key":"d","text":"1 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 16 g of CH₄?$j$ and x.options = $j$[{"key":"a","text":"80 $N_A$"},{"key":"b","text":"5 $N_A$"},{"key":"c","text":"10 $N_A$"},{"key":"d","text":"1 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 16/16 = 1 mol molecules.
Atoms = 1 × 5 = 5 mol = 5 $N_A$.

Why not the others:
- **A:** Turn grams into moles first: n = m/M.
- **C:** CH₄ has 5 atoms per molecule.
- **D:** That is the number of MOLECULES; each CH₄ has 5 atoms.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 196 g of H₂SO₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"2 $N_A$"},{"key":"b","text":"28 $N_A$"},{"key":"c","text":"14 $N_A$"},{"key":"d","text":"1372 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 196 g of H₂SO₄?$j$ and x.options = $j$[{"key":"a","text":"2 $N_A$"},{"key":"b","text":"28 $N_A$"},{"key":"c","text":"14 $N_A$"},{"key":"d","text":"1372 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = 196/98 = 2 mol molecules.
Atoms = 2 × 7 = 14 mol = 14 $N_A$.

Why not the others:
- **A:** That is the number of MOLECULES; each H₂SO₄ has 7 atoms.
- **B:** H₂SO₄ has 7 atoms per molecule.
- **D:** Turn grams into moles first: n = m/M.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 1.7 g of NH₃?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"6.8 $N_A$"},{"key":"b","text":"0.4 $N_A$"},{"key":"c","text":"0.1 $N_A$"},{"key":"d","text":"0.8 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 1.7 g of NH₃?$j$ and x.options = $j$[{"key":"a","text":"6.8 $N_A$"},{"key":"b","text":"0.4 $N_A$"},{"key":"c","text":"0.1 $N_A$"},{"key":"d","text":"0.8 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n = 1.7/17 = 0.1 mol molecules.
Atoms = 0.1 × 4 = 0.4 mol = 0.4 $N_A$.

Why not the others:
- **A:** Turn grams into moles first: n = m/M.
- **C:** That is the number of MOLECULES; each NH₃ has 4 atoms.
- **D:** NH₃ has 4 atoms per molecule.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 8 g of CH₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"40 $N_A$"},{"key":"b","text":"5 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"2.5 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 8 g of CH₄?$j$ and x.options = $j$[{"key":"a","text":"40 $N_A$"},{"key":"b","text":"5 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"2.5 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n = 8/16 = 0.5 mol molecules.
Atoms = 0.5 × 5 = 2.5 mol = 2.5 $N_A$.

Why not the others:
- **A:** Turn grams into moles first: n = m/M.
- **B:** CH₄ has 5 atoms per molecule.
- **C:** That is the number of MOLECULES; each CH₄ has 5 atoms.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 1.6 g of CH₄?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"8 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"0.1 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 1.6 g of CH₄?$j$ and x.options = $j$[{"key":"a","text":"8 $N_A$"},{"key":"b","text":"1 $N_A$"},{"key":"c","text":"0.5 $N_A$"},{"key":"d","text":"0.1 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = 1.6/16 = 0.1 mol molecules.
Atoms = 0.1 × 5 = 0.5 mol = 0.5 $N_A$.

Why not the others:
- **A:** Turn grams into moles first: n = m/M.
- **B:** CH₄ has 5 atoms per molecule.
- **D:** That is the number of MOLECULES; each CH₄ has 5 atoms.

> Atoms = molecules × atoms per molecule.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$How many atoms in total are there in 22 g of CO₂?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3 $N_A$"},{"key":"b","text":"66 $N_A$"},{"key":"c","text":"1.5 $N_A$"},{"key":"d","text":"0.5 $N_A$"}]$j$::jsonb, 'engine:C1.4.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$How many atoms in total are there in 22 g of CO₂?$j$ and x.options = $j$[{"key":"a","text":"3 $N_A$"},{"key":"b","text":"66 $N_A$"},{"key":"c","text":"1.5 $N_A$"},{"key":"d","text":"0.5 $N_A$"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n = 22/44 = 0.5 mol molecules.
Atoms = 0.5 × 3 = 1.5 mol = 1.5 $N_A$.

Why not the others:
- **A:** CO₂ has 3 atoms per molecule.
- **B:** Turn grams into moles first: n = m/M.
- **D:** That is the number of MOLECULES; each CO₂ has 3 atoms.

> Atoms = molecules × atoms per molecule.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t004', pg_temp.tid('csca_chem', 1, 4), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.4.t004","topic":"C1.4","level":2,"contexts":[{"f":"Na₂CO₃","M":106},{"f":"CaCl₂","M":111},{"f":"MgSO₄","M":120},{"f":"KCl","M":74.5},{"f":"CuSO₄","M":160},{"f":"NaOH","M":40}],"vars":{"c":{"set":[0.1,0.2,0.5,1,2]},"V":{"set":[100,250,500,1000]}},"derived":{"n":"c*V/1000","m":"c*V/1000*M"},"constraints":["nice(m, 'dec2')"],"variants":[{"stems":["What mass of {f} is needed to make {V} mL of {c} mol/L solution?"],"answer":"m","unit":"g","format":"auto","distractors":[{"expr":"c*V*M","why":"Change mL to L first."},{"expr":"c*V/1000","why":"That is moles; multiply by M = {M}."},{"expr":"c*M","why":"That is for 1 L; here V = {V} mL."}],"solution":["n = cV = {c} × {=V/1000} = {n} mol.","m = nM = {n} × {M} = {m} g."]}],"concept":["m = cVM."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.t005', pg_temp.tid('csca_chem', 1, 4), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C1.4.t005","topic":"C1.4","level":3,"contexts":[{"r":"Zn","Mr":65,"g":"H₂","k":1},{"r":"Mg","Mr":24,"g":"H₂","k":1},{"r":"Fe","Mr":56,"g":"H₂","k":1},{"r":"CaCO₃","Mr":100,"g":"CO₂","k":1},{"r":"Al","Mr":27,"g":"H₂","k":1.5}],"vars":{"n":{"set":[0.1,0.2,0.5,1]}},"derived":{"m":"n*Mr","V":"n*k*22.4"},"constraints":["nice(m, 'dec1')","nice(V, 'dec2')"],"variants":[{"stems":["{m} g of {r} reacts completely with excess hydrochloric acid. What volume of {g} forms at STP?"],"answer":"V","unit":"L","format":"dec2","distractors":[{"expr":"n*22.4*2","why":"Use the mole ratio from the balanced equation."},{"expr":"m*22.4","why":"Change grams to moles: n = m/M."},{"expr":"n*k*24","why":"At STP Vm = 22.4 L/mol."}],"solution":["n({r}) = {m}/{Mr} = {n} mol.","Mole ratio {r} : {g} = 1 : {k} → n({g}) = {=n*k} mol.","V = {=n*k} × 22.4 = {V} L."]}],"concept":["Mass → moles → ratio → volume."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$4.8 g of Mg reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"8.96 L"},{"key":"b","text":"4.8 L"},{"key":"c","text":"107.52 L"},{"key":"d","text":"4.48 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$4.8 g of Mg reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"8.96 L"},{"key":"b","text":"4.8 L"},{"key":"c","text":"107.52 L"},{"key":"d","text":"4.48 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$n(Mg) = 4.8/24 = 0.2 mol.
Mole ratio Mg : H₂ = 1 : 1 → n(H₂) = 0.2 mol.
V = 0.2 × 22.4 = 4.48 L.

Why not the others:
- **A:** Use the mole ratio from the balanced equation.
- **B:** At STP Vm = 22.4 L/mol.
- **C:** Change grams to moles: n = m/M.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$100 g of CaCO₃ reacts completely with excess hydrochloric acid. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"44.8 L"},{"key":"b","text":"22.4 L"},{"key":"c","text":"2240 L"},{"key":"d","text":"24 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$100 g of CaCO₃ reacts completely with excess hydrochloric acid. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"44.8 L"},{"key":"b","text":"22.4 L"},{"key":"c","text":"2240 L"},{"key":"d","text":"24 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(CaCO₃) = 100/100 = 1 mol.
Mole ratio CaCO₃ : CO₂ = 1 : 1 → n(CO₂) = 1 mol.
V = 1 × 22.4 = 22.4 L.

Why not the others:
- **A:** Use the mole ratio from the balanced equation.
- **C:** Change grams to moles: n = m/M.
- **D:** At STP Vm = 22.4 L/mol.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$50 g of CaCO₃ reacts completely with excess hydrochloric acid. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"11.2 L"},{"key":"c","text":"12 L"},{"key":"d","text":"1120 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$50 g of CaCO₃ reacts completely with excess hydrochloric acid. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"11.2 L"},{"key":"c","text":"12 L"},{"key":"d","text":"1120 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(CaCO₃) = 50/100 = 0.5 mol.
Mole ratio CaCO₃ : CO₂ = 1 : 1 → n(CO₂) = 0.5 mol.
V = 0.5 × 22.4 = 11.2 L.

Why not the others:
- **A:** Use the mole ratio from the balanced equation.
- **C:** At STP Vm = 22.4 L/mol.
- **D:** Change grams to moles: n = m/M.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$13.5 g of Al reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"16.8 L"},{"key":"b","text":"18 L"},{"key":"c","text":"22.4 L"},{"key":"d","text":"302.4 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$13.5 g of Al reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"16.8 L"},{"key":"b","text":"18 L"},{"key":"c","text":"22.4 L"},{"key":"d","text":"302.4 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(Al) = 13.5/27 = 0.5 mol.
Mole ratio Al : H₂ = 1 : 1.5 → n(H₂) = 0.75 mol.
V = 0.75 × 22.4 = 16.8 L.

Why not the others:
- **B:** At STP Vm = 22.4 L/mol.
- **C:** Use the mole ratio from the balanced equation.
- **D:** Change grams to moles: n = m/M.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$20 g of CaCO₃ reacts completely with excess hydrochloric acid. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"4.48 L"},{"key":"b","text":"4.8 L"},{"key":"c","text":"448 L"},{"key":"d","text":"8.96 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$20 g of CaCO₃ reacts completely with excess hydrochloric acid. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"4.48 L"},{"key":"b","text":"4.8 L"},{"key":"c","text":"448 L"},{"key":"d","text":"8.96 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(CaCO₃) = 20/100 = 0.2 mol.
Mole ratio CaCO₃ : CO₂ = 1 : 1 → n(CO₂) = 0.2 mol.
V = 0.2 × 22.4 = 4.48 L.

Why not the others:
- **B:** At STP Vm = 22.4 L/mol.
- **C:** Change grams to moles: n = m/M.
- **D:** Use the mole ratio from the balanced equation.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$6.5 g of Zn reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2.24 L"},{"key":"b","text":"2.4 L"},{"key":"c","text":"145.6 L"},{"key":"d","text":"4.48 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$6.5 g of Zn reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"2.24 L"},{"key":"b","text":"2.4 L"},{"key":"c","text":"145.6 L"},{"key":"d","text":"4.48 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(Zn) = 6.5/65 = 0.1 mol.
Mole ratio Zn : H₂ = 1 : 1 → n(H₂) = 0.1 mol.
V = 0.1 × 22.4 = 2.24 L.

Why not the others:
- **B:** At STP Vm = 22.4 L/mol.
- **C:** Change grams to moles: n = m/M.
- **D:** Use the mole ratio from the balanced equation.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.7 g of Al reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"3.36 L"},{"key":"b","text":"4.48 L"},{"key":"c","text":"3.6 L"},{"key":"d","text":"60.48 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2.7 g of Al reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"3.36 L"},{"key":"b","text":"4.48 L"},{"key":"c","text":"3.6 L"},{"key":"d","text":"60.48 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(Al) = 2.7/27 = 0.1 mol.
Mole ratio Al : H₂ = 1 : 1.5 → n(H₂) = 0.15 mol.
V = 0.15 × 22.4 = 3.36 L.

Why not the others:
- **B:** Use the mole ratio from the balanced equation.
- **C:** At STP Vm = 22.4 L/mol.
- **D:** Change grams to moles: n = m/M.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$65 g of Zn reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"1456 L"},{"key":"d","text":"24 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$65 g of Zn reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"44.8 L"},{"key":"c","text":"1456 L"},{"key":"d","text":"24 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(Zn) = 65/65 = 1 mol.
Mole ratio Zn : H₂ = 1 : 1 → n(H₂) = 1 mol.
V = 1 × 22.4 = 22.4 L.

Why not the others:
- **B:** Use the mole ratio from the balanced equation.
- **C:** Change grams to moles: n = m/M.
- **D:** At STP Vm = 22.4 L/mol.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$2.4 g of Mg reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"4.48 L"},{"key":"b","text":"53.76 L"},{"key":"c","text":"2.24 L"},{"key":"d","text":"2.4 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$2.4 g of Mg reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"4.48 L"},{"key":"b","text":"53.76 L"},{"key":"c","text":"2.24 L"},{"key":"d","text":"2.4 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(Mg) = 2.4/24 = 0.1 mol.
Mole ratio Mg : H₂ = 1 : 1 → n(H₂) = 0.1 mol.
V = 0.1 × 22.4 = 2.24 L.

Why not the others:
- **A:** Use the mole ratio from the balanced equation.
- **B:** Change grams to moles: n = m/M.
- **D:** At STP Vm = 22.4 L/mol.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$10 g of CaCO₃ reacts completely with excess hydrochloric acid. What volume of CO₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"2.4 L"},{"key":"b","text":"4.48 L"},{"key":"c","text":"2.24 L"},{"key":"d","text":"224 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$10 g of CaCO₃ reacts completely with excess hydrochloric acid. What volume of CO₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"2.4 L"},{"key":"b","text":"4.48 L"},{"key":"c","text":"2.24 L"},{"key":"d","text":"224 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$n(CaCO₃) = 10/100 = 0.1 mol.
Mole ratio CaCO₃ : CO₂ = 1 : 1 → n(CO₂) = 0.1 mol.
V = 0.1 × 22.4 = 2.24 L.

Why not the others:
- **A:** At STP Vm = 22.4 L/mol.
- **B:** Use the mole ratio from the balanced equation.
- **D:** Change grams to moles: n = m/M.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$28 g of Fe reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"11.2 L"},{"key":"b","text":"22.4 L"},{"key":"c","text":"12 L"},{"key":"d","text":"627.2 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$28 g of Fe reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"11.2 L"},{"key":"b","text":"22.4 L"},{"key":"c","text":"12 L"},{"key":"d","text":"627.2 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$n(Fe) = 28/56 = 0.5 mol.
Mole ratio Fe : H₂ = 1 : 1 → n(H₂) = 0.5 mol.
V = 0.5 × 22.4 = 11.2 L.

Why not the others:
- **B:** Use the mole ratio from the balanced equation.
- **C:** At STP Vm = 22.4 L/mol.
- **D:** Change grams to moles: n = m/M.

> Mass → moles → ratio → volume.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$12 g of Mg reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"11.2 L"},{"key":"c","text":"12 L"},{"key":"d","text":"268.8 L"}]$j$::jsonb, 'engine:C1.4.t005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$12 g of Mg reacts completely with excess hydrochloric acid. What volume of H₂ forms at STP?$j$ and x.options = $j$[{"key":"a","text":"22.4 L"},{"key":"b","text":"11.2 L"},{"key":"c","text":"12 L"},{"key":"d","text":"268.8 L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$n(Mg) = 12/24 = 0.5 mol.
Mole ratio Mg : H₂ = 1 : 1 → n(H₂) = 0.5 mol.
V = 0.5 × 22.4 = 11.2 L.

Why not the others:
- **A:** Use the mole ratio from the balanced equation.
- **C:** At STP Vm = 22.4 L/mol.
- **D:** Change grams to moles: n = m/M.

> Mass → moles → ratio → volume.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.4.p002', pg_temp.tid('csca_chem', 1, 4), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C1.4.p002","topic":"C1.4","level":3,"stems":{"pick_true":["Let N_A be the Avogadro constant. Which statement is correct?"],"pick_false":["Let N_A be the Avogadro constant. Which statement is NOT correct?"]},"true":[{"text":"1 mol of CH₄ contains 10N_A electrons.","why":"6 + 4 = 10 electrons per molecule."},{"text":"1.7 g of NH₃ contains 0.1N_A molecules.","why":"1.7/17 = 0.1 mol."},{"text":"28 g of N₂ and CO mixture contains N_A molecules.","why":"Both have M = 28."},{"text":"2.24 L of O₂ at STP contains 0.2N_A oxygen atoms.","why":"0.1 mol O₂ × 2."},{"text":"1 mol Na₂O₂ contains 3N_A ions.","why":"2Na⁺ + O₂²⁻."}],"false":[{"text":"1 mol Na₂O₂ contains 4N_A ions.","why":"Peroxide is ONE ion, O₂²⁻: 3 ions."},{"text":"11.2 L of CCl₄ at STP contains 0.5N_A molecules.","why":"CCl₄ is a liquid at STP."},{"text":"1 L of 0.1 mol/L CH₃COOH contains 0.1N_A H⁺.","why":"Weak acid: far fewer H⁺."},{"text":"1 mol Fe reacting with excess Cl₂ loses 2N_A electrons.","why":"Fe → Fe³⁺: 3N_A."},{"text":"0.1 mol/L Na₂CO₃ solution contains 0.2N_A Na⁺.","why":"No volume given."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.5.t003', pg_temp.tid('csca_chem', 1, 5), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C1.5.t003","topic":"C1.5","level":2,"vars":{"P":{"set":[100,150,200,300]},"k":{"set":[2,3,4]}},"variants":[{"stems":["A fixed amount of gas at {P} kPa is compressed to 1/{k} of its volume at constant temperature. What is the new pressure?"],"answer":"P*k","unit":"kPa","format":"int","distractors":[{"expr":"P/k","why":"Smaller volume → HIGHER pressure (PV constant)."},{"expr":"P","why":"Pressure changes when V changes."},{"expr":"P*k*k","why":"P ∝ 1/V, not 1/V²."}],"solution":["P₁V₁ = P₂V₂.","P₂ = {P} × {k} = {=P*k} kPa."]},{"stems":["A sealed rigid container of gas at {P} kPa and 300 K is heated to {=300*k} K. What is the new pressure?"],"answer":"P*k","unit":"kPa","format":"int","distractors":[{"expr":"P/k","why":"Heating at constant volume RAISES the pressure."},{"expr":"P","why":"P/T is constant at fixed V."},{"expr":"P+300*k","why":"P is proportional to T (in K)."}],"solution":["V constant: P/T constant.","P₂ = {P} × {=300*k}/300 = {=P*k} kPa."]}],"concept":["Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 200 kPa and 300 K is heated to 900 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200 kPa"},{"key":"b","text":"1200 kPa"},{"key":"c","text":"600 kPa"},{"key":"d","text":"1100 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 200 kPa and 300 K is heated to 900 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"200 kPa"},{"key":"b","text":"1200 kPa"},{"key":"c","text":"600 kPa"},{"key":"d","text":"1100 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V constant: P/T constant.
P₂ = 200 × 900/300 = 600 kPa.

Why not the others:
- **A:** P/T is constant at fixed V.
- **B:** A common slip value — recheck each step.
- **D:** P is proportional to T (in K).

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 150 kPa and 300 K is heated to 1200 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1350 kPa"},{"key":"b","text":"1200 kPa"},{"key":"c","text":"600 kPa"},{"key":"d","text":"150 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 150 kPa and 300 K is heated to 1200 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"1350 kPa"},{"key":"b","text":"1200 kPa"},{"key":"c","text":"600 kPa"},{"key":"d","text":"150 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$V constant: P/T constant.
P₂ = 150 × 1200/300 = 600 kPa.

Why not the others:
- **A:** P is proportional to T (in K).
- **B:** A common slip value — recheck each step.
- **D:** P/T is constant at fixed V.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 100 kPa is compressed to 1/4 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"400 kPa"},{"key":"b","text":"25 kPa"},{"key":"c","text":"1600 kPa"},{"key":"d","text":"100 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 100 kPa is compressed to 1/4 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"400 kPa"},{"key":"b","text":"25 kPa"},{"key":"c","text":"1600 kPa"},{"key":"d","text":"100 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 100 × 4 = 400 kPa.

Why not the others:
- **B:** Smaller volume → HIGHER pressure (PV constant).
- **C:** P ∝ 1/V, not 1/V².
- **D:** Pressure changes when V changes.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 100 kPa and 300 K is heated to 1200 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"400 kPa"},{"key":"b","text":"100 kPa"},{"key":"c","text":"1300 kPa"},{"key":"d","text":"25 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 100 kPa and 300 K is heated to 1200 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"400 kPa"},{"key":"b","text":"100 kPa"},{"key":"c","text":"1300 kPa"},{"key":"d","text":"25 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V constant: P/T constant.
P₂ = 100 × 1200/300 = 400 kPa.

Why not the others:
- **B:** P/T is constant at fixed V.
- **C:** P is proportional to T (in K).
- **D:** Heating at constant volume RAISES the pressure.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 300 kPa is compressed to 1/3 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"100 kPa"},{"key":"b","text":"300 kPa"},{"key":"c","text":"900 kPa"},{"key":"d","text":"2700 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 300 kPa is compressed to 1/3 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"100 kPa"},{"key":"b","text":"300 kPa"},{"key":"c","text":"900 kPa"},{"key":"d","text":"2700 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 300 × 3 = 900 kPa.

Why not the others:
- **A:** Smaller volume → HIGHER pressure (PV constant).
- **B:** Pressure changes when V changes.
- **D:** P ∝ 1/V, not 1/V².

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 300 kPa and 300 K is heated to 900 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1200 kPa"},{"key":"b","text":"100 kPa"},{"key":"c","text":"300 kPa"},{"key":"d","text":"900 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 300 kPa and 300 K is heated to 900 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"1200 kPa"},{"key":"b","text":"100 kPa"},{"key":"c","text":"300 kPa"},{"key":"d","text":"900 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V constant: P/T constant.
P₂ = 300 × 900/300 = 900 kPa.

Why not the others:
- **A:** P is proportional to T (in K).
- **B:** Heating at constant volume RAISES the pressure.
- **C:** P/T is constant at fixed V.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 150 kPa is compressed to 1/2 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"600 kPa"},{"key":"b","text":"150 kPa"},{"key":"c","text":"75 kPa"},{"key":"d","text":"300 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 150 kPa is compressed to 1/2 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"600 kPa"},{"key":"b","text":"150 kPa"},{"key":"c","text":"75 kPa"},{"key":"d","text":"300 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 150 × 2 = 300 kPa.

Why not the others:
- **A:** P ∝ 1/V, not 1/V².
- **B:** Pressure changes when V changes.
- **C:** Smaller volume → HIGHER pressure (PV constant).

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 100 kPa and 300 K is heated to 900 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"300 kPa"},{"key":"b","text":"1000 kPa"},{"key":"c","text":"100 kPa"},{"key":"d","text":"600 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 100 kPa and 300 K is heated to 900 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"300 kPa"},{"key":"b","text":"1000 kPa"},{"key":"c","text":"100 kPa"},{"key":"d","text":"600 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V constant: P/T constant.
P₂ = 100 × 900/300 = 300 kPa.

Why not the others:
- **B:** P is proportional to T (in K).
- **C:** P/T is constant at fixed V.
- **D:** A common slip value — recheck each step.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 200 kPa and 300 K is heated to 1200 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"800 kPa"},{"key":"b","text":"200 kPa"},{"key":"c","text":"1400 kPa"},{"key":"d","text":"50 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 200 kPa and 300 K is heated to 1200 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"800 kPa"},{"key":"b","text":"200 kPa"},{"key":"c","text":"1400 kPa"},{"key":"d","text":"50 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V constant: P/T constant.
P₂ = 200 × 1200/300 = 800 kPa.

Why not the others:
- **B:** P/T is constant at fixed V.
- **C:** P is proportional to T (in K).
- **D:** Heating at constant volume RAISES the pressure.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 300 kPa and 300 K is heated to 1200 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1200 kPa"},{"key":"b","text":"75 kPa"},{"key":"c","text":"300 kPa"},{"key":"d","text":"1500 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 300 kPa and 300 K is heated to 1200 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"1200 kPa"},{"key":"b","text":"75 kPa"},{"key":"c","text":"300 kPa"},{"key":"d","text":"1500 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V constant: P/T constant.
P₂ = 300 × 1200/300 = 1200 kPa.

Why not the others:
- **B:** Heating at constant volume RAISES the pressure.
- **C:** P/T is constant at fixed V.
- **D:** P is proportional to T (in K).

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 150 kPa and 300 K is heated to 900 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"150 kPa"},{"key":"b","text":"450 kPa"},{"key":"c","text":"1050 kPa"},{"key":"d","text":"50 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 150 kPa and 300 K is heated to 900 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"150 kPa"},{"key":"b","text":"450 kPa"},{"key":"c","text":"1050 kPa"},{"key":"d","text":"50 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V constant: P/T constant.
P₂ = 150 × 900/300 = 450 kPa.

Why not the others:
- **A:** P/T is constant at fixed V.
- **C:** P is proportional to T (in K).
- **D:** Heating at constant volume RAISES the pressure.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 200 kPa and 300 K is heated to 600 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"400 kPa"},{"key":"b","text":"800 kPa"},{"key":"c","text":"100 kPa"},{"key":"d","text":"200 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 200 kPa and 300 K is heated to 600 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"400 kPa"},{"key":"b","text":"800 kPa"},{"key":"c","text":"100 kPa"},{"key":"d","text":"200 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$V constant: P/T constant.
P₂ = 200 × 600/300 = 400 kPa.

Why not the others:
- **B:** P is proportional to T (in K).
- **C:** Heating at constant volume RAISES the pressure.
- **D:** P/T is constant at fixed V.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 100 kPa and 300 K is heated to 600 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"700 kPa"},{"key":"b","text":"200 kPa"},{"key":"c","text":"100 kPa"},{"key":"d","text":"50 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 100 kPa and 300 K is heated to 600 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"700 kPa"},{"key":"b","text":"200 kPa"},{"key":"c","text":"100 kPa"},{"key":"d","text":"50 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V constant: P/T constant.
P₂ = 100 × 600/300 = 200 kPa.

Why not the others:
- **A:** P is proportional to T (in K).
- **C:** P/T is constant at fixed V.
- **D:** Heating at constant volume RAISES the pressure.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 150 kPa and 300 K is heated to 600 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"75 kPa"},{"key":"b","text":"150 kPa"},{"key":"c","text":"750 kPa"},{"key":"d","text":"300 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 150 kPa and 300 K is heated to 600 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"75 kPa"},{"key":"b","text":"150 kPa"},{"key":"c","text":"750 kPa"},{"key":"d","text":"300 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$V constant: P/T constant.
P₂ = 150 × 600/300 = 300 kPa.

Why not the others:
- **A:** Heating at constant volume RAISES the pressure.
- **B:** P/T is constant at fixed V.
- **C:** P is proportional to T (in K).

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A sealed rigid container of gas at 300 kPa and 300 K is heated to 600 K. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"900 kPa"},{"key":"b","text":"600 kPa"},{"key":"c","text":"300 kPa"},{"key":"d","text":"150 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A sealed rigid container of gas at 300 kPa and 300 K is heated to 600 K. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"900 kPa"},{"key":"b","text":"600 kPa"},{"key":"c","text":"300 kPa"},{"key":"d","text":"150 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$V constant: P/T constant.
P₂ = 300 × 600/300 = 600 kPa.

Why not the others:
- **A:** P is proportional to T (in K).
- **C:** P/T is constant at fixed V.
- **D:** Heating at constant volume RAISES the pressure.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 200 kPa is compressed to 1/2 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"800 kPa"},{"key":"b","text":"400 kPa"},{"key":"c","text":"200 kPa"},{"key":"d","text":"100 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 200 kPa is compressed to 1/2 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"800 kPa"},{"key":"b","text":"400 kPa"},{"key":"c","text":"200 kPa"},{"key":"d","text":"100 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 200 × 2 = 400 kPa.

Why not the others:
- **A:** P ∝ 1/V, not 1/V².
- **C:** Pressure changes when V changes.
- **D:** Smaller volume → HIGHER pressure (PV constant).

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 150 kPa is compressed to 1/4 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"150 kPa"},{"key":"b","text":"600 kPa"},{"key":"c","text":"1200 kPa"},{"key":"d","text":"2400 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 150 kPa is compressed to 1/4 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"150 kPa"},{"key":"b","text":"600 kPa"},{"key":"c","text":"1200 kPa"},{"key":"d","text":"2400 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 150 × 4 = 600 kPa.

Why not the others:
- **A:** Pressure changes when V changes.
- **C:** A common slip value — recheck each step.
- **D:** P ∝ 1/V, not 1/V².

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 200 kPa is compressed to 1/4 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"3200 kPa"},{"key":"b","text":"50 kPa"},{"key":"c","text":"200 kPa"},{"key":"d","text":"800 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 200 kPa is compressed to 1/4 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"3200 kPa"},{"key":"b","text":"50 kPa"},{"key":"c","text":"200 kPa"},{"key":"d","text":"800 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 200 × 4 = 800 kPa.

Why not the others:
- **A:** P ∝ 1/V, not 1/V².
- **B:** Smaller volume → HIGHER pressure (PV constant).
- **C:** Pressure changes when V changes.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 300 kPa is compressed to 1/4 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"4800 kPa"},{"key":"b","text":"300 kPa"},{"key":"c","text":"1200 kPa"},{"key":"d","text":"75 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 300 kPa is compressed to 1/4 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"4800 kPa"},{"key":"b","text":"300 kPa"},{"key":"c","text":"1200 kPa"},{"key":"d","text":"75 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 300 × 4 = 1200 kPa.

Why not the others:
- **A:** P ∝ 1/V, not 1/V².
- **B:** Pressure changes when V changes.
- **D:** Smaller volume → HIGHER pressure (PV constant).

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 300 kPa is compressed to 1/2 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"600 kPa"},{"key":"b","text":"150 kPa"},{"key":"c","text":"300 kPa"},{"key":"d","text":"1200 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 300 kPa is compressed to 1/2 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"600 kPa"},{"key":"b","text":"150 kPa"},{"key":"c","text":"300 kPa"},{"key":"d","text":"1200 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 300 × 2 = 600 kPa.

Why not the others:
- **B:** Smaller volume → HIGHER pressure (PV constant).
- **C:** Pressure changes when V changes.
- **D:** P ∝ 1/V, not 1/V².

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 100 kPa is compressed to 1/3 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"600 kPa"},{"key":"b","text":"300 kPa"},{"key":"c","text":"900 kPa"},{"key":"d","text":"100 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 100 kPa is compressed to 1/3 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"600 kPa"},{"key":"b","text":"300 kPa"},{"key":"c","text":"900 kPa"},{"key":"d","text":"100 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 100 × 3 = 300 kPa.

Why not the others:
- **A:** A common slip value — recheck each step.
- **C:** P ∝ 1/V, not 1/V².
- **D:** Pressure changes when V changes.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 100 kPa is compressed to 1/2 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"200 kPa"},{"key":"b","text":"100 kPa"},{"key":"c","text":"50 kPa"},{"key":"d","text":"400 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 100 kPa is compressed to 1/2 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"200 kPa"},{"key":"b","text":"100 kPa"},{"key":"c","text":"50 kPa"},{"key":"d","text":"400 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 100 × 2 = 200 kPa.

Why not the others:
- **B:** Pressure changes when V changes.
- **C:** Smaller volume → HIGHER pressure (PV constant).
- **D:** P ∝ 1/V, not 1/V².

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 200 kPa is compressed to 1/3 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"1800 kPa"},{"key":"b","text":"1200 kPa"},{"key":"c","text":"600 kPa"},{"key":"d","text":"200 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 200 kPa is compressed to 1/3 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"1800 kPa"},{"key":"b","text":"1200 kPa"},{"key":"c","text":"600 kPa"},{"key":"d","text":"200 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 200 × 3 = 600 kPa.

Why not the others:
- **A:** P ∝ 1/V, not 1/V².
- **B:** A common slip value — recheck each step.
- **D:** Pressure changes when V changes.

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A fixed amount of gas at 150 kPa is compressed to 1/3 of its volume at constant temperature. What is the new pressure?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"150 kPa"},{"key":"b","text":"450 kPa"},{"key":"c","text":"50 kPa"},{"key":"d","text":"1350 kPa"}]$j$::jsonb, 'engine:C1.5.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 1, 5) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A fixed amount of gas at 150 kPa is compressed to 1/3 of its volume at constant temperature. What is the new pressure?$j$ and x.options = $j$[{"key":"a","text":"150 kPa"},{"key":"b","text":"450 kPa"},{"key":"c","text":"50 kPa"},{"key":"d","text":"1350 kPa"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$P₁V₁ = P₂V₂.
P₂ = 150 × 3 = 450 kPa.

Why not the others:
- **A:** Pressure changes when V changes.
- **C:** Smaller volume → HIGHER pressure (PV constant).
- **D:** P ∝ 1/V, not 1/V².

> Boyle: PV const (T fixed). Charles/Gay-Lussac: V/T or P/T const.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C1.5.t004', pg_temp.tid('csca_chem', 1, 5), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C1.5.t004","topic":"C1.5","level":3,"contexts":[{"a":"O₂","Ma":32,"b":"CH₄","Mb":16,"r":"1 : 2","w":"2 : 1","q":"1 : 4"},{"a":"CO₂","Ma":44,"b":"O₂","Mb":32,"r":"8 : 11","w":"11 : 8","q":"64 : 121"},{"a":"SO₂","Ma":64,"b":"O₂","Mb":32,"r":"1 : 2","w":"2 : 1","q":"1 : 4"},{"a":"N₂","Ma":28,"b":"H₂","Mb":2,"r":"1 : 14","w":"14 : 1","q":"1 : 196"},{"a":"SO₂","Ma":64,"b":"CH₄","Mb":16,"r":"1 : 4","w":"4 : 1","q":"1 : 16"},{"a":"CO₂","Ma":44,"b":"CH₄","Mb":16,"r":"4 : 11","w":"11 : 4","q":"16 : 121"}],"variants":[{"stems":["Equal MASSES of {a} and {b} are at the same temperature and pressure. What is the ratio V({a}) : V({b})?"],"answer_text":"{r}","distractors":[{"text":"{w}","why":"Same mass → n ∝ 1/M, and V ∝ n: the heavier gas has the smaller volume."},{"text":"1 : 1","why":"Equal masses are not equal moles."},{"text":"{q}","why":"V ∝ n = m/M — no squares."}],"solution":["Same T, P: V ∝ n.","Same m: n ∝ 1/M → V({a}) : V({b}) = {Mb} : {Ma} = {r}."]}],"concept":["Same T, P: V ∝ n; same mass: n ∝ 1/M."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p002', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p002","topic":"C2.1","level":2,"stems":{"pick_true":["Which statement about chlorine and its compounds is correct?"],"pick_false":["Which statement about chlorine and its compounds is NOT correct?"]},"true":[{"text":"Chlorine water bleaches because it contains HClO.","why":"HClO is a strong oxidant."},{"text":"Cl₂ reacts with NaOH to make bleach (NaClO).","why":"Cl₂ + 2NaOH → NaCl + NaClO + H₂O."},{"text":"Hydrogen burns in chlorine with a pale flame, giving HCl.","why":"H₂ + Cl₂ → 2HCl."},{"text":"Freshly made chlorine water turns blue litmus red, then colourless.","why":"HCl acidic, HClO bleaches."},{"text":"Cl₂ is a yellow-green, poisonous gas.","why":"Physical properties."}],"false":[{"text":"Dry Cl₂ bleaches dry coloured cloth.","why":"Bleaching needs water (HClO forms)."},{"text":"Long-stored chlorine water bleaches better than fresh.","why":"HClO decomposes in light: 2HClO → 2HCl + O₂."},{"text":"Iron burns in Cl₂ to form FeCl₂.","why":"FeCl₃ forms."},{"text":"Cl₂ is very soluble in saturated NaCl solution.","why":"That is why saturated brine is used to remove HCl from Cl₂."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Physical properties.

Why not the others:
- **A:** False: FeCl₃ forms.
- **B:** False: Bleaching needs water (HClO forms).
- **C:** False: That is why saturated brine is used to remove HCl from Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"c","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"c","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: HCl acidic, HClO bleaches.

Why not the others:
- **A:** False: Bleaching needs water (HClO forms).
- **B:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **D:** False: That is why saturated brine is used to remove HCl from Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"d","text":"Freshly made chlorine water turns blue litmus red, then colourless."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"d","text":"Freshly made chlorine water turns blue litmus red, then colourless."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: HCl acidic, HClO bleaches.

Why not the others:
- **A:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **B:** False: FeCl₃ forms.
- **C:** False: Bleaching needs water (HClO forms).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"d","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"d","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.

Why not the others:
- **A:** False: Bleaching needs water (HClO forms).
- **B:** False: FeCl₃ forms.
- **C:** False: That is why saturated brine is used to remove HCl from Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"d","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"d","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Bleaching needs water (HClO forms).

Why not the others:
- **A:** True: Physical properties.
- **C:** True: HCl acidic, HClO bleaches.
- **D:** True: H₂ + Cl₂ → 2HCl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Bleaching needs water (HClO forms).

Why not the others:
- **A:** True: HClO is a strong oxidant.
- **C:** True: H₂ + Cl₂ → 2HCl.
- **D:** True: Physical properties.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"b","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"c","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"d","text":"Chlorine water bleaches because it contains HClO."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"b","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"c","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"d","text":"Chlorine water bleaches because it contains HClO."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: That is why saturated brine is used to remove HCl from Cl₂.

Why not the others:
- **A:** True: H₂ + Cl₂ → 2HCl.
- **C:** True: Physical properties.
- **D:** True: HClO is a strong oxidant.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"b","text":"Chlorine water bleaches because it contains HClO."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"b","text":"Chlorine water bleaches because it contains HClO."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: FeCl₃ forms.

Why not the others:
- **A:** True: HCl acidic, HClO bleaches.
- **B:** True: HClO is a strong oxidant.
- **C:** True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"b","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"c","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"b","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"c","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: H₂ + Cl₂ → 2HCl.

Why not the others:
- **B:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **C:** False: Bleaching needs water (HClO forms).
- **D:** False: FeCl₃ forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Chlorine water bleaches because it contains HClO."},{"key":"d","text":"Long-stored chlorine water bleaches better than fresh."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Chlorine water bleaches because it contains HClO."},{"key":"d","text":"Long-stored chlorine water bleaches better than fresh."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: HClO is a strong oxidant.

Why not the others:
- **A:** False: That is why saturated brine is used to remove HCl from Cl₂.
- **B:** False: Bleaching needs water (HClO forms).
- **D:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"d","text":"Chlorine water bleaches because it contains HClO."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"d","text":"Chlorine water bleaches because it contains HClO."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Bleaching needs water (HClO forms).

Why not the others:
- **B:** True: HCl acidic, HClO bleaches.
- **C:** True: H₂ + Cl₂ → 2HCl.
- **D:** True: HClO is a strong oxidant.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"d","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"d","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: H₂ + Cl₂ → 2HCl.

Why not the others:
- **A:** False: That is why saturated brine is used to remove HCl from Cl₂.
- **B:** False: FeCl₃ forms.
- **C:** False: Bleaching needs water (HClO forms).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"b","text":"Chlorine water bleaches because it contains HClO."},{"key":"c","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"d","text":"Dry Cl₂ bleaches dry coloured cloth."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"b","text":"Chlorine water bleaches because it contains HClO."},{"key":"c","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"d","text":"Dry Cl₂ bleaches dry coloured cloth."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: HClO is a strong oxidant.

Why not the others:
- **A:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **C:** False: FeCl₃ forms.
- **D:** False: Bleaching needs water (HClO forms).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"b","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"c","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"d","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"b","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"c","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"d","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.

Why not the others:
- **A:** False: That is why saturated brine is used to remove HCl from Cl₂.
- **B:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **C:** False: FeCl₃ forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"b","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"c","text":"Chlorine water bleaches because it contains HClO."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"b","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"c","text":"Chlorine water bleaches because it contains HClO."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: HClO is a strong oxidant.

Why not the others:
- **A:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **B:** False: That is why saturated brine is used to remove HCl from Cl₂.
- **D:** False: FeCl₃ forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: That is why saturated brine is used to remove HCl from Cl₂.

Why not the others:
- **A:** True: HClO is a strong oxidant.
- **B:** True: H₂ + Cl₂ → 2HCl.
- **C:** True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Physical properties.

Why not the others:
- **A:** False: Bleaching needs water (HClO forms).
- **B:** False: FeCl₃ forms.
- **C:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"c","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"d","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"c","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"d","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: That is why saturated brine is used to remove HCl from Cl₂.

Why not the others:
- **A:** True: HClO is a strong oxidant.
- **B:** True: Physical properties.
- **D:** True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Bleaching needs water (HClO forms).

Why not the others:
- **B:** True: HCl acidic, HClO bleaches.
- **C:** True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.
- **D:** True: Physical properties.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"d","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"d","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Bleaching needs water (HClO forms).

Why not the others:
- **A:** True: H₂ + Cl₂ → 2HCl.
- **C:** True: Physical properties.
- **D:** True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"b","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"c","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"b","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"c","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: H₂ + Cl₂ → 2HCl.

Why not the others:
- **A:** False: FeCl₃ forms.
- **C:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **D:** False: That is why saturated brine is used to remove HCl from Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: FeCl₃ forms.

Why not the others:
- **A:** True: Physical properties.
- **B:** True: HCl acidic, HClO bleaches.
- **C:** True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"d","text":"Iron burns in Cl₂ to form FeCl₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: HClO is a strong oxidant.

Why not the others:
- **B:** False: Bleaching needs water (HClO forms).
- **C:** False: That is why saturated brine is used to remove HCl from Cl₂.
- **D:** False: FeCl₃ forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"b","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Dry Cl₂ bleaches dry coloured cloth."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"b","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Dry Cl₂ bleaches dry coloured cloth."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.

Why not the others:
- **A:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **B:** False: That is why saturated brine is used to remove HCl from Cl₂.
- **D:** False: Bleaching needs water (HClO forms).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Chlorine water bleaches because it contains HClO."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: That is why saturated brine is used to remove HCl from Cl₂.

Why not the others:
- **A:** True: HClO is a strong oxidant.
- **B:** True: HCl acidic, HClO bleaches.
- **C:** True: Physical properties.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"b","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"c","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"b","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"c","text":"Cl₂ is a yellow-green, poisonous gas."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Physical properties.

Why not the others:
- **A:** False: FeCl₃ forms.
- **B:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **D:** False: That is why saturated brine is used to remove HCl from Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."},{"key":"b","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"c","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"d","text":"Cl₂ is very soluble in saturated NaCl solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: H₂ + Cl₂ → 2HCl.

Why not the others:
- **B:** False: Bleaching needs water (HClO forms).
- **C:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.
- **D:** False: That is why saturated brine is used to remove HCl from Cl₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"c","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"c","text":"Long-stored chlorine water bleaches better than fresh."},{"key":"d","text":"Cl₂ is a yellow-green, poisonous gas."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Physical properties.

Why not the others:
- **A:** False: Bleaching needs water (HClO forms).
- **B:** False: That is why saturated brine is used to remove HCl from Cl₂.
- **C:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Dry Cl₂ bleaches dry coloured cloth."},{"key":"b","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"c","text":"Cl₂ reacts with NaOH to make bleach (NaClO)."},{"key":"d","text":"Hydrogen burns in chlorine with a pale flame, giving HCl."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Bleaching needs water (HClO forms).

Why not the others:
- **B:** True: HCl acidic, HClO bleaches.
- **C:** True: Cl₂ + 2NaOH → NaCl + NaClO + H₂O.
- **D:** True: H₂ + Cl₂ → 2HCl.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about chlorine and its compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"d","text":"Long-stored chlorine water bleaches better than fresh."}]$j$::jsonb, 'engine:C2.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about chlorine and its compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cl₂ is very soluble in saturated NaCl solution."},{"key":"b","text":"Iron burns in Cl₂ to form FeCl₂."},{"key":"c","text":"Freshly made chlorine water turns blue litmus red, then colourless."},{"key":"d","text":"Long-stored chlorine water bleaches better than fresh."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: HCl acidic, HClO bleaches.

Why not the others:
- **A:** False: That is why saturated brine is used to remove HCl from Cl₂.
- **B:** False: FeCl₃ forms.
- **D:** False: HClO decomposes in light: 2HClO → 2HCl + O₂.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p003', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p003","topic":"C2.1","level":2,"stems":{"pick_true":["Which statement about sulfur and nitrogen compounds is correct?"],"pick_false":["Which statement about sulfur and nitrogen compounds is NOT correct?"]},"true":[{"text":"SO₂ makes magenta (fuchsine) solution colourless; heating brings the colour back.","why":"SO₂ bleaching is reversible."},{"text":"Concentrated H₂SO₄ turns sugar black (dehydration).","why":"Removes H and O as water."},{"text":"Cold concentrated HNO₃ passivates iron and aluminium.","why":"A thin oxide layer forms."},{"text":"NO₂ is a red-brown gas; NO is colourless.","why":"Physical properties."},{"text":"Cu reacts with concentrated H₂SO₄ when heated, giving SO₂.","why":"Cu + 2H₂SO₄ → CuSO₄ + SO₂ + 2H₂O."}],"false":[{"text":"SO₂ bleaching is permanent, like HClO.","why":"SO₂ bleaching reverses on heating."},{"text":"Cu reacts with dilute HNO₃ to give H₂.","why":"It gives NO, not H₂."},{"text":"Concentrated H₂SO₄ can dry H₂S.","why":"It oxidises H₂S."},{"text":"NO is stable in air.","why":"2NO + O₂ → 2NO₂ at once."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.p004', pg_temp.tid('csca_chem', 2, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.1.p004","topic":"C2.1","level":2,"stems":{"pick_true":["Which statement about metals and their compounds is correct?"],"pick_false":["Which statement about metals and their compounds is NOT correct?"]},"true":[{"text":"Sodium is stored under kerosene.","why":"Reacts with air and water."},{"text":"Al(OH)₃ dissolves in both HCl and NaOH.","why":"Amphoteric hydroxide."},{"text":"Fe(OH)₂ (white) turns red-brown in air.","why":"Oxidised to Fe(OH)₃."},{"text":"Na₂O₂ is pale yellow.","why":"Na₂O is white."},{"text":"Adding Fe powder turns FeCl₃ solution into FeCl₂.","why":"2Fe³⁺ + Fe → 3Fe²⁺."}],"false":[{"text":"Sodium placed in CuSO₄ solution displaces copper metal.","why":"Na reacts with the water first: Cu(OH)₂ forms."},{"text":"Al(OH)₃ dissolves in ammonia solution.","why":"Ammonia is too weak a base."},{"text":"Cu reacts with FeCl₂ solution.","why":"Cu reacts with Fe³⁺, not Fe²⁺."},{"text":"Na₂O is pale yellow.","why":"Na₂O is white; Na₂O₂ is pale yellow."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂O₂ is pale yellow."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂ is pale yellow."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Na₂O is white.

Why not the others:
- **B:** False: Ammonia is too weak a base.
- **C:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **D:** False: Na reacts with the water first: Cu(OH)₂ forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"b","text":"Cu reacts with FeCl₂ solution."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"b","text":"Cu reacts with FeCl₂ solution."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Reacts with air and water.

Why not the others:
- **A:** False: Ammonia is too weak a base.
- **B:** False: Cu reacts with Fe³⁺, not Fe²⁺.
- **D:** False: Na reacts with the water first: Cu(OH)₂ forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"b","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"b","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Na₂O is white; Na₂O₂ is pale yellow.

Why not the others:
- **A:** True: Oxidised to Fe(OH)₃.
- **B:** True: Amphoteric hydroxide.
- **D:** True: 2Fe³⁺ + Fe → 3Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is stored under kerosene."},{"key":"b","text":"Cu reacts with FeCl₂ solution."},{"key":"c","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"d","text":"Na₂O is pale yellow."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is stored under kerosene."},{"key":"b","text":"Cu reacts with FeCl₂ solution."},{"key":"c","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"d","text":"Na₂O is pale yellow."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Reacts with air and water.

Why not the others:
- **B:** False: Cu reacts with Fe³⁺, not Fe²⁺.
- **C:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **D:** False: Na₂O is white; Na₂O₂ is pale yellow.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂O₂ is pale yellow."},{"key":"b","text":"Cu reacts with FeCl₂ solution."},{"key":"c","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"d","text":"Na₂O is pale yellow."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂ is pale yellow."},{"key":"b","text":"Cu reacts with FeCl₂ solution."},{"key":"c","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"d","text":"Na₂O is pale yellow."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Na₂O is white.

Why not the others:
- **B:** False: Cu reacts with Fe³⁺, not Fe²⁺.
- **C:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **D:** False: Na₂O is white; Na₂O₂ is pale yellow.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Na reacts with the water first: Cu(OH)₂ forms.

Why not the others:
- **A:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **B:** True: Na₂O is white.
- **C:** True: Reacts with air and water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with FeCl₂ solution."},{"key":"b","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"c","text":"Na₂O₂ is pale yellow."},{"key":"d","text":"Al(OH)₃ dissolves in ammonia solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with FeCl₂ solution."},{"key":"b","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"c","text":"Na₂O₂ is pale yellow."},{"key":"d","text":"Al(OH)₃ dissolves in ammonia solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Na₂O is white.

Why not the others:
- **A:** False: Cu reacts with Fe³⁺, not Fe²⁺.
- **B:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **D:** False: Ammonia is too weak a base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"b","text":"Na₂O is pale yellow."},{"key":"c","text":"Cu reacts with FeCl₂ solution."},{"key":"d","text":"Fe(OH)₂ (white) turns red-brown in air."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"b","text":"Na₂O is pale yellow."},{"key":"c","text":"Cu reacts with FeCl₂ solution."},{"key":"d","text":"Fe(OH)₂ (white) turns red-brown in air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Oxidised to Fe(OH)₃.

Why not the others:
- **A:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **B:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **C:** False: Cu reacts with Fe³⁺, not Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂O is pale yellow."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Na₂O₂ is pale yellow."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂O is pale yellow."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Na₂O₂ is pale yellow."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Na₂O is white.

Why not the others:
- **A:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **B:** False: Ammonia is too weak a base.
- **D:** False: Cu reacts with Fe³⁺, not Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂O₂ is pale yellow."},{"key":"b","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"c","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂ is pale yellow."},{"key":"b","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"c","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Cu reacts with Fe³⁺, not Fe²⁺.

Why not the others:
- **A:** True: Na₂O is white.
- **B:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **C:** True: Amphoteric hydroxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is stored under kerosene."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is stored under kerosene."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Reacts with air and water.

Why not the others:
- **B:** False: Ammonia is too weak a base.
- **C:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **D:** False: Cu reacts with Fe³⁺, not Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"b","text":"Na₂O is pale yellow."},{"key":"c","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"b","text":"Na₂O is pale yellow."},{"key":"c","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2Fe³⁺ + Fe → 3Fe²⁺.

Why not the others:
- **B:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **C:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **D:** False: Cu reacts with Fe³⁺, not Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium is stored under kerosene."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Cu reacts with FeCl₂ solution."},{"key":"d","text":"Al(OH)₃ dissolves in both HCl and NaOH."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium is stored under kerosene."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Cu reacts with FeCl₂ solution."},{"key":"d","text":"Al(OH)₃ dissolves in both HCl and NaOH."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Cu reacts with Fe³⁺, not Fe²⁺.

Why not the others:
- **A:** True: Reacts with air and water.
- **B:** True: Na₂O is white.
- **D:** True: Amphoteric hydroxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"b","text":"Na₂O is pale yellow."},{"key":"c","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"b","text":"Na₂O is pale yellow."},{"key":"c","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Oxidised to Fe(OH)₃.

Why not the others:
- **A:** False: Ammonia is too weak a base.
- **B:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **D:** False: Na reacts with the water first: Cu(OH)₂ forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2Fe³⁺ + Fe → 3Fe²⁺.

Why not the others:
- **B:** False: Ammonia is too weak a base.
- **C:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **D:** False: Cu reacts with Fe³⁺, not Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"b","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"c","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"b","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"c","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: 2Fe³⁺ + Fe → 3Fe²⁺.

Why not the others:
- **B:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **C:** False: Ammonia is too weak a base.
- **D:** False: Cu reacts with Fe³⁺, not Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂O is pale yellow."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂O is pale yellow."},{"key":"b","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Reacts with air and water.

Why not the others:
- **A:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **B:** False: Ammonia is too weak a base.
- **D:** False: Na reacts with the water first: Cu(OH)₂ forms.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with FeCl₂ solution."},{"key":"b","text":"Sodium is stored under kerosene."},{"key":"c","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"d","text":"Na₂O₂ is pale yellow."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with FeCl₂ solution."},{"key":"b","text":"Sodium is stored under kerosene."},{"key":"c","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"d","text":"Na₂O₂ is pale yellow."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Cu reacts with Fe³⁺, not Fe²⁺.

Why not the others:
- **B:** True: Reacts with air and water.
- **C:** True: Oxidised to Fe(OH)₃.
- **D:** True: Na₂O is white.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"b","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"c","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"b","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"c","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Oxidised to Fe(OH)₃.

Why not the others:
- **A:** False: Ammonia is too weak a base.
- **B:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **D:** False: Cu reacts with Fe³⁺, not Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Na reacts with the water first: Cu(OH)₂ forms.

Why not the others:
- **A:** True: Oxidised to Fe(OH)₃.
- **B:** True: Na₂O is white.
- **C:** True: Reacts with air and water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"b","text":"Cu reacts with FeCl₂ solution."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Fe(OH)₂ (white) turns red-brown in air."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"b","text":"Cu reacts with FeCl₂ solution."},{"key":"c","text":"Sodium is stored under kerosene."},{"key":"d","text":"Fe(OH)₂ (white) turns red-brown in air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Cu reacts with Fe³⁺, not Fe²⁺.

Why not the others:
- **A:** True: Amphoteric hydroxide.
- **C:** True: Reacts with air and water.
- **D:** True: Oxidised to Fe(OH)₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"b","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"c","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"b","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"c","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"d","text":"Cu reacts with FeCl₂ solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Amphoteric hydroxide.

Why not the others:
- **B:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **C:** False: Ammonia is too weak a base.
- **D:** False: Cu reacts with Fe³⁺, not Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"d","text":"Sodium placed in CuSO₄ solution displaces copper metal."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Na reacts with the water first: Cu(OH)₂ forms.

Why not the others:
- **A:** True: Oxidised to Fe(OH)₃.
- **B:** True: Na₂O is white.
- **C:** True: 2Fe³⁺ + Fe → 3Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"b","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"c","text":"Cu reacts with FeCl₂ solution."},{"key":"d","text":"Na₂O is pale yellow."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"b","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"c","text":"Cu reacts with FeCl₂ solution."},{"key":"d","text":"Na₂O is pale yellow."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Amphoteric hydroxide.

Why not the others:
- **A:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **C:** False: Cu reacts with Fe³⁺, not Fe²⁺.
- **D:** False: Na₂O is white; Na₂O₂ is pale yellow.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂O₂ is pale yellow."},{"key":"b","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"c","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"d","text":"Al(OH)₃ dissolves in ammonia solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂O₂ is pale yellow."},{"key":"b","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"c","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"d","text":"Al(OH)₃ dissolves in ammonia solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Ammonia is too weak a base.

Why not the others:
- **A:** True: Na₂O is white.
- **B:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **C:** True: Amphoteric hydroxide.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Na₂O is pale yellow."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"d","text":"Fe(OH)₂ (white) turns red-brown in air."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Na₂O is pale yellow."},{"key":"b","text":"Na₂O₂ is pale yellow."},{"key":"c","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."},{"key":"d","text":"Fe(OH)₂ (white) turns red-brown in air."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: Na₂O is white; Na₂O₂ is pale yellow.

Why not the others:
- **B:** True: Na₂O is white.
- **C:** True: 2Fe³⁺ + Fe → 3Fe²⁺.
- **D:** True: Oxidised to Fe(OH)₃.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"b","text":"Sodium is stored under kerosene."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"b","text":"Sodium is stored under kerosene."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Adding Fe powder turns FeCl₃ solution into FeCl₂."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Na₂O is white; Na₂O₂ is pale yellow.

Why not the others:
- **A:** True: Amphoteric hydroxide.
- **B:** True: Reacts with air and water.
- **D:** True: 2Fe³⁺ + Fe → 3Fe²⁺.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"b","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"c","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"d","text":"Sodium is stored under kerosene."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"b","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"c","text":"Al(OH)₃ dissolves in ammonia solution."},{"key":"d","text":"Sodium is stored under kerosene."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Ammonia is too weak a base.

Why not the others:
- **A:** True: Amphoteric hydroxide.
- **B:** True: Oxidised to Fe(OH)₃.
- **D:** True: Reacts with air and water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Cu reacts with FeCl₂ solution."},{"key":"b","text":"Na₂O is pale yellow."},{"key":"c","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"d","text":"Al(OH)₃ dissolves in ammonia solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Cu reacts with FeCl₂ solution."},{"key":"b","text":"Na₂O is pale yellow."},{"key":"c","text":"Fe(OH)₂ (white) turns red-brown in air."},{"key":"d","text":"Al(OH)₃ dissolves in ammonia solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Oxidised to Fe(OH)₃.

Why not the others:
- **A:** False: Cu reacts with Fe³⁺, not Fe²⁺.
- **B:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **D:** False: Ammonia is too weak a base.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about metals and their compounds is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"b","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Al(OH)₃ dissolves in ammonia solution."}]$j$::jsonb, 'engine:C2.1.p004', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about metals and their compounds is correct?$j$ and x.options = $j$[{"key":"a","text":"Sodium placed in CuSO₄ solution displaces copper metal."},{"key":"b","text":"Al(OH)₃ dissolves in both HCl and NaOH."},{"key":"c","text":"Na₂O is pale yellow."},{"key":"d","text":"Al(OH)₃ dissolves in ammonia solution."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Amphoteric hydroxide.

Why not the others:
- **A:** False: Na reacts with the water first: Cu(OH)₂ forms.
- **C:** False: Na₂O is white; Na₂O₂ is pale yellow.
- **D:** False: Ammonia is too weak a base.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.1.q003', pg_temp.tid('csca_chem', 2, 1), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.1.q003","topic":"C2.1","level":2,"stems":["Which reagent distinguishes Na₂CO₃ solution from NaHCO₃ solution?"],"options":["CaCl₂ solution","Ca(OH)₂ solution","dilute HCl, by whether gas forms","phenolphthalein, by whether it turns pink"],"answer":0,"why_wrong":{"1":"Limewater precipitates CaCO₃ with BOTH.","2":"Both give CO₂ with HCl.","3":"Both solutions are basic."},"explanation":["CaCl₂ gives CaCO₃ ↓ with Na₂CO₃ only (Ca(HCO₃)₂ is soluble)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.q003', pg_temp.tid('csca_chem', 2, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.2.q003","topic":"C2.2","level":2,"stems":["Which reaction is a substitution reaction?"],"options":["CH₄ + Cl₂ →(light) CH₃Cl + HCl","CH₂=CH₂ + H₂O → CH₃CH₂OH","nCH₂=CH₂ → (–CH₂–CH₂–)ₙ","C₂H₅OH + 3O₂ → 2CO₂ + 3H₂O"],"answer":0,"why_wrong":{"1":"Addition to C=C.","2":"Addition polymerisation.","3":"Combustion (oxidation)."},"explanation":["An H is swapped for Cl: substitution."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which reaction is a substitution reaction?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"CH₂=CH₂ + H₂O → CH₃CH₂OH"},{"key":"b","text":"nCH₂=CH₂ → (–CH₂–CH₂–)ₙ"},{"key":"c","text":"CH₄ + Cl₂ →(light) CH₃Cl + HCl"},{"key":"d","text":"C₂H₅OH + 3O₂ → 2CO₂ + 3H₂O"}]$j$::jsonb, 'engine:C2.2.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which reaction is a substitution reaction?$j$ and x.options = $j$[{"key":"a","text":"CH₂=CH₂ + H₂O → CH₃CH₂OH"},{"key":"b","text":"nCH₂=CH₂ → (–CH₂–CH₂–)ₙ"},{"key":"c","text":"CH₄ + Cl₂ →(light) CH₃Cl + HCl"},{"key":"d","text":"C₂H₅OH + 3O₂ → 2CO₂ + 3H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$An H is swapped for Cl: substitution.

Why not the others:
- **A:** Addition to C=C.
- **B:** Addition polymerisation.
- **D:** Combustion (oxidation).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.q004', pg_temp.tid('csca_chem', 2, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.2.q004","topic":"C2.2","level":2,"stems":["How many structural isomers does C₅H₁₂ have?"],"options":["3","2","4","5"],"answer":0,"why_wrong":{"1":"That is C₄H₁₀.","2":"Only pentane, 2-methylbutane, 2,2-dimethylpropane.","3":"C₆H₁₄ has 5."},"explanation":["n-pentane, isopentane, neopentane."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.q005', pg_temp.tid('csca_chem', 2, 2), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C2.2.q005","topic":"C2.2","level":1,"stems":["Which functional group is in acetic acid, CH₃COOH?"],"options":["carboxyl, –COOH","hydroxyl, –OH only","ester, –COO–","aldehyde, –CHO"],"answer":0,"why_wrong":{"1":"That is in alcohols.","2":"Esters are R–COO–R′.","3":"Aldehydes have –CHO."},"explanation":["Carboxylic acids contain –COOH."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which functional group is in acetic acid, CH₃COOH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 2, $j$[{"key":"a","text":"carboxyl, –COOH"},{"key":"b","text":"aldehyde, –CHO"},{"key":"c","text":"hydroxyl, –OH only"},{"key":"d","text":"ester, –COO–"}]$j$::jsonb, 'engine:C2.2.q005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which functional group is in acetic acid, CH₃COOH?$j$ and x.options = $j$[{"key":"a","text":"carboxyl, –COOH"},{"key":"b","text":"aldehyde, –CHO"},{"key":"c","text":"hydroxyl, –OH only"},{"key":"d","text":"ester, –COO–"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Carboxylic acids contain –COOH.

Why not the others:
- **B:** Aldehydes have –CHO.
- **C:** That is in alcohols.
- **D:** Esters are R–COO–R′.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.2.p002', pg_temp.tid('csca_chem', 2, 2), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.2.p002","topic":"C2.2","level":3,"stems":{"pick_true":["Which method separates or identifies the organic substances correctly?"],"pick_false":["Which method is NOT correct?"]},"true":[{"text":"Tell methane from ethene with bromine water.","why":"Only ethene decolourises it."},{"text":"Remove acetic acid from ethyl acetate with saturated Na₂CO₃ solution, then separate.","why":"Acid reacts; ester floats as a separate layer."},{"text":"Tell ethanol from acetic acid with Na₂CO₃ solution.","why":"Only the acid gives CO₂."},{"text":"Tell glucose using fresh Cu(OH)₂, heated (brick-red precipitate).","why":"Aldehyde group reduces Cu(II)."}],"false":[{"text":"Remove ethene from methane with acidic KMnO₄ solution.","why":"Ethene becomes CO₂, a new impurity."},{"text":"Remove acetic acid from ethyl acetate with NaOH solution.","why":"NaOH hydrolyses the ester too."},{"text":"Separate ethanol from water with a separating funnel.","why":"They mix completely; distil."},{"text":"Tell benzene from hexane with bromine water by addition.","why":"Neither adds Br₂."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.3.p001', pg_temp.tid('csca_chem', 2, 3), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.3.p001","topic":"C2.3","level":2,"stems":{"pick_true":["Which statement about redox is correct?"],"pick_false":["Which statement about redox is NOT correct?"]},"true":[{"text":"In a redox reaction, electrons lost = electrons gained.","why":"Electron conservation."},{"text":"An element in its highest oxidation state can only be an oxidising agent.","why":"It can only gain electrons."},{"text":"Every displacement reaction is a redox reaction.","why":"An element becomes a compound."},{"text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced.","why":"Cl 0 → −1 and +1."},{"text":"Fe²⁺ can act as both oxidising and reducing agent.","why":"Middle oxidation state."}],"false":[{"text":"A substance that loses electrons is the oxidising agent.","why":"It is the reducing agent."},{"text":"Every double-displacement reaction is a redox reaction.","why":"None is: no oxidation-number change."},{"text":"The oxidising agent is oxidised.","why":"The oxidising agent is reduced."},{"text":"A metal element can be an oxidising agent.","why":"Metals have no negative oxidation states: only reducing."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"c","text":"Every double-displacement reaction is a redox reaction."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"c","text":"Every double-displacement reaction is a redox reaction."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: None is: no oxidation-number change.

Why not the others:
- **A:** True: Middle oxidation state.
- **B:** True: Cl 0 → −1 and +1.
- **D:** True: Electron conservation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every displacement reaction is a redox reaction."},{"key":"b","text":"Every double-displacement reaction is a redox reaction."},{"key":"c","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Every displacement reaction is a redox reaction."},{"key":"b","text":"Every double-displacement reaction is a redox reaction."},{"key":"c","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: None is: no oxidation-number change.

Why not the others:
- **A:** True: An element becomes a compound.
- **C:** True: Cl 0 → −1 and +1.
- **D:** True: It can only gain electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"A metal element can be an oxidising agent."},{"key":"c","text":"Every double-displacement reaction is a redox reaction."},{"key":"d","text":"The oxidising agent is oxidised."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"A metal element can be an oxidising agent."},{"key":"c","text":"Every double-displacement reaction is a redox reaction."},{"key":"d","text":"The oxidising agent is oxidised."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Middle oxidation state.

Why not the others:
- **B:** False: Metals have no negative oxidation states: only reducing.
- **C:** False: None is: no oxidation-number change.
- **D:** False: The oxidising agent is reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every double-displacement reaction is a redox reaction."},{"key":"b","text":"Every displacement reaction is a redox reaction."},{"key":"c","text":"The oxidising agent is oxidised."},{"key":"d","text":"A substance that loses electrons is the oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"Every double-displacement reaction is a redox reaction."},{"key":"b","text":"Every displacement reaction is a redox reaction."},{"key":"c","text":"The oxidising agent is oxidised."},{"key":"d","text":"A substance that loses electrons is the oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: An element becomes a compound.

Why not the others:
- **A:** False: None is: no oxidation-number change.
- **C:** False: The oxidising agent is reduced.
- **D:** False: It is the reducing agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The oxidising agent is oxidised."},{"key":"b","text":"A metal element can be an oxidising agent."},{"key":"c","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"d","text":"A substance that loses electrons is the oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"The oxidising agent is oxidised."},{"key":"b","text":"A metal element can be an oxidising agent."},{"key":"c","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"d","text":"A substance that loses electrons is the oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Middle oxidation state.

Why not the others:
- **A:** False: The oxidising agent is reduced.
- **B:** False: Metals have no negative oxidation states: only reducing.
- **D:** False: It is the reducing agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every double-displacement reaction is a redox reaction."},{"key":"b","text":"A metal element can be an oxidising agent."},{"key":"c","text":"A substance that loses electrons is the oxidising agent."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"Every double-displacement reaction is a redox reaction."},{"key":"b","text":"A metal element can be an oxidising agent."},{"key":"c","text":"A substance that loses electrons is the oxidising agent."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Electron conservation.

Why not the others:
- **A:** False: None is: no oxidation-number change.
- **B:** False: Metals have no negative oxidation states: only reducing.
- **C:** False: It is the reducing agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"d","text":"Every displacement reaction is a redox reaction."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"d","text":"Every displacement reaction is a redox reaction."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The oxidising agent is reduced.

Why not the others:
- **A:** True: Cl 0 → −1 and +1.
- **C:** True: Electron conservation.
- **D:** True: An element becomes a compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every double-displacement reaction is a redox reaction."},{"key":"b","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"c","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Every double-displacement reaction is a redox reaction."},{"key":"b","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"c","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: None is: no oxidation-number change.

Why not the others:
- **B:** True: Middle oxidation state.
- **C:** True: It can only gain electrons.
- **D:** True: Electron conservation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A metal element can be an oxidising agent."},{"key":"b","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"c","text":"A substance that loses electrons is the oxidising agent."},{"key":"d","text":"The oxidising agent is oxidised."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"A metal element can be an oxidising agent."},{"key":"b","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"c","text":"A substance that loses electrons is the oxidising agent."},{"key":"d","text":"The oxidising agent is oxidised."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Cl 0 → −1 and +1.

Why not the others:
- **A:** False: Metals have no negative oxidation states: only reducing.
- **C:** False: It is the reducing agent.
- **D:** False: The oxidising agent is reduced.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"c","text":"Every displacement reaction is a redox reaction."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"c","text":"Every displacement reaction is a redox reaction."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Metals have no negative oxidation states: only reducing.

Why not the others:
- **A:** True: Middle oxidation state.
- **B:** True: It can only gain electrons.
- **C:** True: An element becomes a compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A substance that loses electrons is the oxidising agent."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"A substance that loses electrons is the oxidising agent."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Electron conservation.

Why not the others:
- **A:** False: It is the reducing agent.
- **B:** False: The oxidising agent is reduced.
- **D:** False: Metals have no negative oxidation states: only reducing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"d","text":"Fe²⁺ can act as both oxidising and reducing agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"d","text":"Fe²⁺ can act as both oxidising and reducing agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The oxidising agent is reduced.

Why not the others:
- **A:** True: Cl 0 → −1 and +1.
- **C:** True: It can only gain electrons.
- **D:** True: Middle oxidation state.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: The oxidising agent is reduced.

Why not the others:
- **A:** True: Electron conservation.
- **C:** True: Cl 0 → −1 and +1.
- **D:** True: It can only gain electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The oxidising agent is oxidised."},{"key":"b","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"c","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"d","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The oxidising agent is oxidised."},{"key":"b","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"c","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"d","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: The oxidising agent is reduced.

Why not the others:
- **B:** True: Middle oxidation state.
- **C:** True: Electron conservation.
- **D:** True: Cl 0 → −1 and +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"A metal element can be an oxidising agent."},{"key":"d","text":"Every double-displacement reaction is a redox reaction."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"A metal element can be an oxidising agent."},{"key":"d","text":"Every double-displacement reaction is a redox reaction."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Cl 0 → −1 and +1.

Why not the others:
- **B:** False: The oxidising agent is reduced.
- **C:** False: Metals have no negative oxidation states: only reducing.
- **D:** False: None is: no oxidation-number change.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"A substance that loses electrons is the oxidising agent."},{"key":"c","text":"Every double-displacement reaction is a redox reaction."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"A substance that loses electrons is the oxidising agent."},{"key":"c","text":"Every double-displacement reaction is a redox reaction."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Middle oxidation state.

Why not the others:
- **B:** False: It is the reducing agent.
- **C:** False: None is: no oxidation-number change.
- **D:** False: Metals have no negative oxidation states: only reducing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A substance that loses electrons is the oxidising agent."},{"key":"b","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"c","text":"The oxidising agent is oxidised."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"A substance that loses electrons is the oxidising agent."},{"key":"b","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"c","text":"The oxidising agent is oxidised."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: It can only gain electrons.

Why not the others:
- **A:** False: It is the reducing agent.
- **C:** False: The oxidising agent is reduced.
- **D:** False: Metals have no negative oxidation states: only reducing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A metal element can be an oxidising agent."},{"key":"b","text":"Every displacement reaction is a redox reaction."},{"key":"c","text":"Every double-displacement reaction is a redox reaction."},{"key":"d","text":"A substance that loses electrons is the oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"A metal element can be an oxidising agent."},{"key":"b","text":"Every displacement reaction is a redox reaction."},{"key":"c","text":"Every double-displacement reaction is a redox reaction."},{"key":"d","text":"A substance that loses electrons is the oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: An element becomes a compound.

Why not the others:
- **A:** False: Metals have no negative oxidation states: only reducing.
- **C:** False: None is: no oxidation-number change.
- **D:** False: It is the reducing agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"b","text":"A substance that loses electrons is the oxidising agent."},{"key":"c","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"b","text":"A substance that loses electrons is the oxidising agent."},{"key":"c","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It is the reducing agent.

Why not the others:
- **A:** True: It can only gain electrons.
- **C:** True: Cl 0 → −1 and +1.
- **D:** True: Electron conservation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every displacement reaction is a redox reaction."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"A substance that loses electrons is the oxidising agent."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"Every displacement reaction is a redox reaction."},{"key":"b","text":"The oxidising agent is oxidised."},{"key":"c","text":"A substance that loses electrons is the oxidising agent."},{"key":"d","text":"A metal element can be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: An element becomes a compound.

Why not the others:
- **B:** False: The oxidising agent is reduced.
- **C:** False: It is the reducing agent.
- **D:** False: Metals have no negative oxidation states: only reducing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"b","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"c","text":"A metal element can be an oxidising agent."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"b","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"c","text":"A metal element can be an oxidising agent."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Metals have no negative oxidation states: only reducing.

Why not the others:
- **A:** True: Electron conservation.
- **B:** True: Middle oxidation state.
- **D:** True: It can only gain electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The oxidising agent is oxidised."},{"key":"b","text":"Every double-displacement reaction is a redox reaction."},{"key":"c","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"d","text":"A substance that loses electrons is the oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"The oxidising agent is oxidised."},{"key":"b","text":"Every double-displacement reaction is a redox reaction."},{"key":"c","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"d","text":"A substance that loses electrons is the oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Middle oxidation state.

Why not the others:
- **A:** False: The oxidising agent is reduced.
- **B:** False: None is: no oxidation-number change.
- **D:** False: It is the reducing agent.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"The oxidising agent is oxidised."},{"key":"b","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"c","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"d","text":"Every displacement reaction is a redox reaction."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"The oxidising agent is oxidised."},{"key":"b","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"c","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"d","text":"Every displacement reaction is a redox reaction."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: The oxidising agent is reduced.

Why not the others:
- **B:** True: Cl 0 → −1 and +1.
- **C:** True: It can only gain electrons.
- **D:** True: An element becomes a compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every displacement reaction is a redox reaction."},{"key":"b","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"c","text":"The oxidising agent is oxidised."},{"key":"d","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Every displacement reaction is a redox reaction."},{"key":"b","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"c","text":"The oxidising agent is oxidised."},{"key":"d","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: The oxidising agent is reduced.

Why not the others:
- **A:** True: An element becomes a compound.
- **B:** True: Middle oxidation state.
- **D:** True: Cl 0 → −1 and +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"b","text":"A substance that loses electrons is the oxidising agent."},{"key":"c","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"b","text":"A substance that loses electrons is the oxidising agent."},{"key":"c","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It is the reducing agent.

Why not the others:
- **A:** True: Electron conservation.
- **C:** True: Middle oxidation state.
- **D:** True: It can only gain electrons.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"A substance that loses electrons is the oxidising agent."},{"key":"c","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"A substance that loses electrons is the oxidising agent."},{"key":"c","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."},{"key":"d","text":"In a redox reaction, electrons lost = electrons gained."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: It is the reducing agent.

Why not the others:
- **A:** True: Middle oxidation state.
- **C:** True: Cl 0 → −1 and +1.
- **D:** True: Electron conservation.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every displacement reaction is a redox reaction."},{"key":"b","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"c","text":"A substance that loses electrons is the oxidising agent."},{"key":"d","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Every displacement reaction is a redox reaction."},{"key":"b","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"c","text":"A substance that loses electrons is the oxidising agent."},{"key":"d","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: It is the reducing agent.

Why not the others:
- **A:** True: An element becomes a compound.
- **B:** True: Electron conservation.
- **D:** True: Cl 0 → −1 and +1.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"A substance that loses electrons is the oxidising agent."},{"key":"b","text":"Every double-displacement reaction is a redox reaction."},{"key":"c","text":"A metal element can be an oxidising agent."},{"key":"d","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is correct?$j$ and x.options = $j$[{"key":"a","text":"A substance that loses electrons is the oxidising agent."},{"key":"b","text":"Every double-displacement reaction is a redox reaction."},{"key":"c","text":"A metal element can be an oxidising agent."},{"key":"d","text":"In Cl₂ + H₂O → HCl + HClO, Cl₂ is both oxidised and reduced."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Cl 0 → −1 and +1.

Why not the others:
- **A:** False: It is the reducing agent.
- **B:** False: None is: no oxidation-number change.
- **C:** False: Metals have no negative oxidation states: only reducing.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Every double-displacement reaction is a redox reaction."},{"key":"b","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"c","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"d","text":"Every displacement reaction is a redox reaction."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Every double-displacement reaction is a redox reaction."},{"key":"b","text":"An element in its highest oxidation state can only be an oxidising agent."},{"key":"c","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"d","text":"Every displacement reaction is a redox reaction."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$False: None is: no oxidation-number change.

Why not the others:
- **B:** True: It can only gain electrons.
- **C:** True: Middle oxidation state.
- **D:** True: An element becomes a compound.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which statement about redox is NOT correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"c","text":"The oxidising agent is oxidised."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb, 'engine:C2.3.p001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which statement about redox is NOT correct?$j$ and x.options = $j$[{"key":"a","text":"Fe²⁺ can act as both oxidising and reducing agent."},{"key":"b","text":"In a redox reaction, electrons lost = electrons gained."},{"key":"c","text":"The oxidising agent is oxidised."},{"key":"d","text":"An element in its highest oxidation state can only be an oxidising agent."}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: The oxidising agent is reduced.

Why not the others:
- **A:** True: Middle oxidation state.
- **B:** True: Electron conservation.
- **D:** True: It can only gain electrons.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.3.t002', pg_temp.tid('csca_chem', 2, 3), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C2.3.t002","topic":"C2.3","level":3,"vars":{"n":{"set":[0.1,0.2,0.5,1]},"m":{"set":[0.3,0.6,1.5,3]}},"variants":[{"stems":["In 2KMnO₄ + 16HCl(conc) → 2KCl + 2MnCl₂ + 5Cl₂↑ + 8H₂O, how many moles of HCl are OXIDISED when {n} mol of KMnO₄ reacts?"],"answer":"5*n","unit":"mol","format":"auto","distractors":[{"expr":"8*n","why":"Only the HCl that becomes Cl₂ is oxidised (10 of 16)."},{"expr":"n","why":"Mn +7 → +2 takes 5 e⁻ per KMnO₄."},{"expr":"2.5*n","why":"That is moles of Cl₂; each Cl₂ needs 2 HCl."}],"solution":["Mn: +7 → +2, gains 5 e⁻ per KMnO₄.","Each oxidised HCl gives 1 e⁻ → {=5*n} mol HCl oxidised."]},{"stems":["In 3Cu + 8HNO₃(dil) → 3Cu(NO₃)₂ + 2NO↑ + 4H₂O, how many moles of HNO₃ act as the oxidising agent when {m} mol of Cu reacts?"],"answer":"2*m/3","unit":"mol","format":"auto","distractors":[{"expr":"8*m/3","why":"Only the HNO₃ that becomes NO is reduced."},{"expr":"2*m","why":"3 Cu : 2 NO."},{"expr":"m","why":"Each Cu gives 2 e⁻; each N gains 3 e⁻."}],"solution":["Cu: 2 e⁻ each; N +5 → +2: 3 e⁻ each.","{m} mol Cu → {=2*m} mol e⁻ → {=2*m/3} mol HNO₃ reduced."]}],"concept":["Only the part whose oxidation number changes counts as oxidised/reduced."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.4.p002', pg_temp.tid('csca_chem', 2, 4), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.4.p002","topic":"C2.4","level":3,"stems":{"pick_true":["Which group of ions can exist together in large amounts in a strongly BASIC solution?"],"pick_false":[]},"true":[{"text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻","why":"None reacts with OH⁻."},{"text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻","why":"No precipitate or gas."},{"text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻","why":"Stable in base."}],"false":[{"text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻","why":"NH₄⁺ + OH⁻ → NH₃·H₂O."},{"text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻","why":"Mg(OH)₂ precipitates."},{"text":"Na⁺, HCO₃⁻, Cl⁻, K⁺","why":"HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O."},{"text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻","why":"Fe(OH)₃ precipitates."},{"text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻","why":"Cu(OH)₂ precipitates."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **A:** False: Fe(OH)₃ precipitates.
- **B:** False: Mg(OH)₂ precipitates.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"b","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"b","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **A:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **B:** False: Fe(OH)₃ precipitates.
- **D:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **A:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **D:** False: Mg(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"c","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"c","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **A:** False: Cu(OH)₂ precipitates.
- **C:** False: Mg(OH)₂ precipitates.
- **D:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"b","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"b","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **B:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **C:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **D:** False: Cu(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **A:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **D:** False: Cu(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"c","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"c","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **A:** False: Cu(OH)₂ precipitates.
- **B:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **D:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **B:** False: Cu(OH)₂ precipitates.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **D:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **A:** False: Mg(OH)₂ precipitates.
- **B:** False: Fe(OH)₃ precipitates.
- **C:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"d","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"d","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **B:** False: Fe(OH)₃ precipitates.
- **C:** False: Cu(OH)₂ precipitates.
- **D:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **A:** False: Mg(OH)₂ precipitates.
- **C:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **D:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **A:** False: Mg(OH)₂ precipitates.
- **B:** False: Cu(OH)₂ precipitates.
- **D:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **B:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **D:** False: Cu(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"b","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"b","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **A:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **B:** False: Fe(OH)₃ precipitates.
- **C:** False: Mg(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **A:** False: Cu(OH)₂ precipitates.
- **B:** False: Mg(OH)₂ precipitates.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **B:** False: Cu(OH)₂ precipitates.
- **C:** False: Fe(OH)₃ precipitates.
- **D:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **A:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **B:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **D:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **A:** False: Fe(OH)₃ precipitates.
- **B:** False: Mg(OH)₂ precipitates.
- **C:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **B:** False: Cu(OH)₂ precipitates.
- **C:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **D:** False: Mg(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"c","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **A:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **B:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **D:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **A:** False: Mg(OH)₂ precipitates.
- **B:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"d","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"d","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **A:** False: Mg(OH)₂ precipitates.
- **B:** False: Cu(OH)₂ precipitates.
- **D:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"c","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"c","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **A:** False: Cu(OH)₂ precipitates.
- **C:** False: Fe(OH)₃ precipitates.
- **D:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **A:** False: Cu(OH)₂ precipitates.
- **C:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **D:** False: Mg(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **A:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **B:** False: Mg(OH)₂ precipitates.
- **D:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"d","text":"Na⁺, Ba²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: No precipitate or gas.

Why not the others:
- **A:** False: Cu(OH)₂ precipitates.
- **B:** False: Mg(OH)₂ precipitates.
- **C:** False: Fe(OH)₃ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"b","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"b","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **B:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **D:** False: Mg(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"d","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Na⁺, HCO₃⁻, Cl⁻, K⁺"},{"key":"b","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"},{"key":"c","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"d","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **A:** False: HCO₃⁻ + OH⁻ → CO₃²⁻ + H₂O.
- **B:** False: Mg(OH)₂ precipitates.
- **C:** False: Cu(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"K⁺, Na⁺, SO₄²⁻, CO₃²⁻"},{"key":"b","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"c","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"},{"key":"d","text":"K⁺, Mg²⁺, Cl⁻, NO₃⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Stable in base.

Why not the others:
- **B:** False: Cu(OH)₂ precipitates.
- **C:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.
- **D:** False: Mg(OH)₂ precipitates.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"c","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"d","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb, 'engine:C2.4.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which group of ions can exist together in large amounts in a strongly BASIC solution?$j$ and x.options = $j$[{"key":"a","text":"Fe³⁺, K⁺, Cl⁻, NO₃⁻"},{"key":"b","text":"K⁺, Na⁺, AlO₂⁻, NO₃⁻"},{"key":"c","text":"Cu²⁺, Na⁺, SO₄²⁻, Cl⁻"},{"key":"d","text":"Na⁺, NH₄⁺, Cl⁻, SO₄²⁻"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: None reacts with OH⁻.

Why not the others:
- **A:** False: Fe(OH)₃ precipitates.
- **C:** False: Cu(OH)₂ precipitates.
- **D:** False: NH₄⁺ + OH⁻ → NH₃·H₂O.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.4.p003', pg_temp.tid('csca_chem', 2, 4), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C2.4.p003","topic":"C2.4","level":2,"stems":{"pick_true":["Which ionic equation is correct?"],"pick_false":["Which ionic equation is NOT correct?"]},"true":[{"text":"Fe + Cu²⁺ → Fe²⁺ + Cu","why":"Displacement; Fe gives Fe²⁺."},{"text":"Ba²⁺ + SO₄²⁻ → BaSO₄↓","why":"Precipitate."},{"text":"Cl₂ + 2OH⁻ → Cl⁻ + ClO⁻ + H₂O","why":"Bleach formation."},{"text":"Al₂O₃ + 2OH⁻ → 2AlO₂⁻ + H₂O","why":"Amphoteric oxide in base."},{"text":"2Fe³⁺ + Cu → 2Fe²⁺ + Cu²⁺","why":"Charge 6+ = 6+."}],"false":[{"text":"Fe³⁺ + Cu → Fe²⁺ + Cu²⁺","why":"Charge does not balance (3+ vs 4+)."},{"text":"Na + H₂O → Na⁺ + OH⁻ + H₂↑","why":"H not balanced: 2Na + 2H₂O → 2Na⁺ + 2OH⁻ + H₂."},{"text":"CH₃COOH + OH⁻ → ... written as H⁺ + OH⁻ → H₂O","why":"Acetic acid is weak: keep CH₃COOH."},{"text":"Cu + 2H⁺ → Cu²⁺ + H₂↑","why":"Cu does not react with dilute non-oxidising acid."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C2.4.q003', pg_temp.tid('csca_chem', 2, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C2.4.q003","topic":"C2.4","level":2,"stems":["A solution gives a white precipitate with BaCl₂ that does NOT dissolve in dilute HCl. To be sure the solution contains SO₄²⁻, you should first:"],"options":["add dilute HCl (no change), then add BaCl₂","add AgNO₃","add BaCl₂ then HNO₃","heat the solution"],"answer":0,"why_wrong":{"1":"AgNO₃ tests Cl⁻.","2":"HNO₃ can oxidise SO₃²⁻ to SO₄²⁻ — a false positive.","3":"Not a test."},"explanation":["Acidifying first removes CO₃²⁻/SO₃²⁻ and shows no Ag⁺ (AgCl would form)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$A solution gives a white precipitate with BaCl₂ that does NOT dissolve in dilute HCl. To be sure the solution contains SO₄²⁻, you should first:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"add dilute HCl (no change), then add BaCl₂"},{"key":"b","text":"heat the solution"},{"key":"c","text":"add AgNO₃"},{"key":"d","text":"add BaCl₂ then HNO₃"}]$j$::jsonb, 'engine:C2.4.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 2, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$A solution gives a white precipitate with BaCl₂ that does NOT dissolve in dilute HCl. To be sure the solution contains SO₄²⁻, you should first:$j$ and x.options = $j$[{"key":"a","text":"add dilute HCl (no change), then add BaCl₂"},{"key":"b","text":"heat the solution"},{"key":"c","text":"add AgNO₃"},{"key":"d","text":"add BaCl₂ then HNO₃"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Acidifying first removes CO₃²⁻/SO₃²⁻ and shows no Ag⁺ (AgCl would form).

Why not the others:
- **B:** Not a test.
- **C:** AgNO₃ tests Cl⁻.
- **D:** HNO₃ can oxidise SO₃²⁻ to SO₄²⁻ — a false positive.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.1.t002', pg_temp.tid('csca_chem', 3, 1), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C3.1.t002","topic":"C3.1","level":2,"contexts":[{"s":"Na⁺","Z":11,"q":1},{"s":"Mg²⁺","Z":12,"q":2},{"s":"Al³⁺","Z":13,"q":3},{"s":"Cl⁻","Z":17,"q":-1},{"s":"S²⁻","Z":16,"q":-2},{"s":"O²⁻","Z":8,"q":-2},{"s":"F⁻","Z":9,"q":-1},{"s":"K⁺","Z":19,"q":1},{"s":"Ca²⁺","Z":20,"q":2}],"variants":[{"stems":["How many electrons does the ion {s} have?"],"answer":"Z-q","format":"int","distractors":[{"expr":"Z","why":"That is the atom; the ion has gained/lost electrons."},{"expr":"Z+q","why":"A positive ion has LOST electrons."},{"expr":"Z-2*q","why":"Charge {q} means {q} electrons lost (negative: gained)."}],"solution":["Electrons = Z − charge = {Z} − ({q}) = {=Z-q}."]}],"concept":["Cation: fewer electrons than protons; anion: more."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.1.q001', pg_temp.tid('csca_chem', 3, 1), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.1.q001","topic":"C3.1","level":2,"stems":["X and Y are in period 3. X is in group IA, Y in group VIIA. Which is correct?"],"options":["X and Y form the ionic compound XY","X has a smaller atomic radius than Y","Y is a metal","X's hydroxide is a weak base"],"answer":0,"why_wrong":{"1":"Radius decreases across a period: X (Na) is larger.","2":"Y is Cl, a non-metal.","3":"NaOH is a strong base."},"explanation":["X = Na, Y = Cl → NaCl (ionic)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$X and Y are in period 3. X is in group IA, Y in group VIIA. Which is correct?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"X has a smaller atomic radius than Y"},{"key":"b","text":"X and Y form the ionic compound XY"},{"key":"c","text":"Y is a metal"},{"key":"d","text":"X's hydroxide is a weak base"}]$j$::jsonb, 'engine:C3.1.q001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$X and Y are in period 3. X is in group IA, Y in group VIIA. Which is correct?$j$ and x.options = $j$[{"key":"a","text":"X has a smaller atomic radius than Y"},{"key":"b","text":"X and Y form the ionic compound XY"},{"key":"c","text":"Y is a metal"},{"key":"d","text":"X's hydroxide is a weak base"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$X = Na, Y = Cl → NaCl (ionic).

Why not the others:
- **A:** Radius decreases across a period: X (Na) is larger.
- **C:** Y is Cl, a non-metal.
- **D:** NaOH is a strong base.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.1.p002', pg_temp.tid('csca_chem', 3, 1), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.1.p002","topic":"C3.1","level":3,"stems":{"pick_true":["For the short-period elements below, which comparison is correct?"],"pick_false":["Which comparison is NOT correct?"]},"true":[{"text":"Atomic radius: Na > Mg > Al","why":"Same period, radius falls."},{"text":"Acidity: HClO₄ > H₂SO₄ > H₃PO₄","why":"Non-metallic character Cl > S > P."},{"text":"Basicity: NaOH > Mg(OH)₂ > Al(OH)₃","why":"Metallic Na > Mg > Al."},{"text":"Stability: HF > HCl > HBr","why":"Non-metallic F > Cl > Br."},{"text":"Ion radius: O²⁻ > F⁻ > Na⁺ > Mg²⁺","why":"Isoelectronic: more protons, smaller."}],"false":[{"text":"Atomic radius: Cl > S > P","why":"Radius falls left → right: P > S > Cl."},{"text":"Acidity: H₃PO₄ > H₂SO₄","why":"S is more non-metallic."},{"text":"Ion radius: Na⁺ > F⁻","why":"Isoelectronic: F⁻ (9 p) larger."},{"text":"Metallic character: Al > Mg","why":"Mg is more metallic."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.q003', pg_temp.tid('csca_chem', 3, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.2.q003","topic":"C3.2","level":2,"stems":["Which contains both ionic and covalent bonds?"],"options":["NaOH","HCl","MgCl₂","H₂O₂"],"answer":0,"why_wrong":{"1":"Only covalent.","2":"Only ionic.","3":"Only covalent (O–O and O–H)."},"explanation":["Na⁺ and OH⁻ are ionic; O–H inside OH⁻ is covalent."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which contains both ionic and covalent bonds?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"MgCl₂"},{"key":"b","text":"HCl"},{"key":"c","text":"H₂O₂"},{"key":"d","text":"NaOH"}]$j$::jsonb, 'engine:C3.2.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which contains both ionic and covalent bonds?$j$ and x.options = $j$[{"key":"a","text":"MgCl₂"},{"key":"b","text":"HCl"},{"key":"c","text":"H₂O₂"},{"key":"d","text":"NaOH"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$Na⁺ and OH⁻ are ionic; O–H inside OH⁻ is covalent.

Why not the others:
- **A:** Only ionic.
- **B:** Only covalent.
- **C:** Only covalent (O–O and O–H).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.q004', pg_temp.tid('csca_chem', 3, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.2.q004","topic":"C3.2","level":2,"stems":["Which molecule is non-polar but contains polar bonds?"],"options":["CO₂","H₂O","NH₃","N₂"],"answer":0,"why_wrong":{"1":"Bent: polar.","2":"Pyramidal: polar.","3":"N≡N is a non-polar bond."},"explanation":["Linear CO₂: the two C=O dipoles cancel."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.2.q005', pg_temp.tid('csca_chem', 3, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.2.q005","topic":"C3.2","level":2,"stems":["Which has the highest melting point?"],"options":["SiO₂","CO₂","NaCl","H₂O"],"answer":0,"why_wrong":{"1":"Molecular: very low.","2":"Ionic: high, but lower than network SiO₂.","3":"Molecular with H-bonds."},"explanation":["Covalent network solid: SiO₂ (~1700 °C)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which has the highest melting point?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"SiO₂"},{"key":"b","text":"CO₂"},{"key":"c","text":"NaCl"},{"key":"d","text":"H₂O"}]$j$::jsonb, 'engine:C3.2.q005', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which has the highest melting point?$j$ and x.options = $j$[{"key":"a","text":"SiO₂"},{"key":"b","text":"CO₂"},{"key":"c","text":"NaCl"},{"key":"d","text":"H₂O"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Covalent network solid: SiO₂ (~1700 °C).

Why not the others:
- **B:** Molecular: very low.
- **C:** Ionic: high, but lower than network SiO₂.
- **D:** Molecular with H-bonds.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.t002', pg_temp.tid('csca_chem', 3, 3), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C3.3.t002","topic":"C3.3","level":2,"vars":{"v":{"set":[0.2,0.4,0.6,0.8]}},"variants":[{"stems":["For N₂ + 3H₂ ⇌ 2NH₃, v(N₂) = {v} mol/(L·min). What is v(NH₃)?"],"answer":"2*v","unit":"mol/(L·min)","format":"auto","distractors":[{"expr":"3*v","why":"That is v(H₂)."},{"expr":"v","why":"Rates are in the ratio 1 : 3 : 2."},{"expr":"v/2","why":"NH₃ coefficient 2 is BIGGER than N₂'s 1."}],"solution":["v(N₂) : v(NH₃) = 1 : 2.","v(NH₃) = {=2*v} mol/(L·min)."]},{"stems":["For 2SO₂ + O₂ ⇌ 2SO₃, v(SO₂) = {v} mol/(L·s). What is v(O₂)?"],"answer":"v/2","unit":"mol/(L·s)","format":"auto","distractors":[{"expr":"2*v","why":"O₂ has the SMALLER coefficient."},{"expr":"v","why":"Ratio 2 : 1."},{"expr":"v/4","why":"SO₂ : O₂ = 2 : 1 — halve once."}],"solution":["v(SO₂) : v(O₂) = 2 : 1.","v(O₂) = {=v/2} mol/(L·s)."]}],"concept":["Rate ratio = coefficient ratio."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.t003', pg_temp.tid('csca_chem', 3, 3), 'template', 3, 'csca', 'en', $j${"kind":"template","id":"C3.3.t003","topic":"C3.3","level":3,"vars":{"a":{"set":[1,2,3,4]},"x":{"set":[0.5,1]}},"derived":{"K":"(2*x)^2/((a-x)*(3*a-3*x)^3)"},"constraints":["a > x"],"variants":[{"stems":["In a 1 L vessel, {a} mol N₂ and {=3*a} mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium {=2*x} mol NH₃ is present. How many moles of H₂ remain?"],"answer":"3*a-3*x","unit":"mol","format":"auto","distractors":[{"expr":"3*a-2*x","why":"Use the ratio: forming {=2*x} mol NH₃ uses {=3*x} mol H₂."},{"expr":"3*a-x","why":"H₂ used = 3 × N₂ used."},{"expr":"a-x","why":"That is the N₂ left."}],"solution":["N₂ used = {x} mol (ratio 1 : 2 with NH₃).","H₂ used = {=3*x} mol → left {=3*a-3*x} mol."]}],"concept":["Use a change table (start / change / equilibrium) with the coefficient ratio."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 1 L vessel, 1 mol N₂ and 3 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 1 mol NH₃ is present. How many moles of H₂ remain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1.5 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"2.5 mol"}]$j$::jsonb, 'engine:C3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 1 L vessel, 1 mol N₂ and 3 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 1 mol NH₃ is present. How many moles of H₂ remain?$j$ and x.options = $j$[{"key":"a","text":"1.5 mol"},{"key":"b","text":"2 mol"},{"key":"c","text":"0.5 mol"},{"key":"d","text":"2.5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N₂ used = 0.5 mol (ratio 1 : 2 with NH₃).
H₂ used = 1.5 mol → left 1.5 mol.

Why not the others:
- **B:** Use the ratio: forming 1 mol NH₃ uses 1.5 mol H₂.
- **C:** That is the N₂ left.
- **D:** H₂ used = 3 × N₂ used.

> Use a change table (start / change / equilibrium) with the coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 1 L vessel, 2 mol N₂ and 6 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 1 mol NH₃ is present. How many moles of H₂ remain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"5.5 mol"},{"key":"b","text":"1.5 mol"},{"key":"c","text":"4.5 mol"},{"key":"d","text":"5 mol"}]$j$::jsonb, 'engine:C3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 1 L vessel, 2 mol N₂ and 6 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 1 mol NH₃ is present. How many moles of H₂ remain?$j$ and x.options = $j$[{"key":"a","text":"5.5 mol"},{"key":"b","text":"1.5 mol"},{"key":"c","text":"4.5 mol"},{"key":"d","text":"5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$N₂ used = 0.5 mol (ratio 1 : 2 with NH₃).
H₂ used = 1.5 mol → left 4.5 mol.

Why not the others:
- **A:** H₂ used = 3 × N₂ used.
- **B:** That is the N₂ left.
- **D:** Use the ratio: forming 1 mol NH₃ uses 1.5 mol H₂.

> Use a change table (start / change / equilibrium) with the coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 1 L vessel, 3 mol N₂ and 9 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 2 mol NH₃ is present. How many moles of H₂ remain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"8 mol"},{"key":"b","text":"6 mol"},{"key":"c","text":"7 mol"},{"key":"d","text":"2 mol"}]$j$::jsonb, 'engine:C3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 1 L vessel, 3 mol N₂ and 9 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 2 mol NH₃ is present. How many moles of H₂ remain?$j$ and x.options = $j$[{"key":"a","text":"8 mol"},{"key":"b","text":"6 mol"},{"key":"c","text":"7 mol"},{"key":"d","text":"2 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$N₂ used = 1 mol (ratio 1 : 2 with NH₃).
H₂ used = 3 mol → left 6 mol.

Why not the others:
- **A:** H₂ used = 3 × N₂ used.
- **C:** Use the ratio: forming 2 mol NH₃ uses 3 mol H₂.
- **D:** That is the N₂ left.

> Use a change table (start / change / equilibrium) with the coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 1 L vessel, 4 mol N₂ and 12 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 1 mol NH₃ is present. How many moles of H₂ remain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"11.5 mol"},{"key":"b","text":"3.5 mol"},{"key":"c","text":"11 mol"},{"key":"d","text":"10.5 mol"}]$j$::jsonb, 'engine:C3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 1 L vessel, 4 mol N₂ and 12 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 1 mol NH₃ is present. How many moles of H₂ remain?$j$ and x.options = $j$[{"key":"a","text":"11.5 mol"},{"key":"b","text":"3.5 mol"},{"key":"c","text":"11 mol"},{"key":"d","text":"10.5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$N₂ used = 0.5 mol (ratio 1 : 2 with NH₃).
H₂ used = 1.5 mol → left 10.5 mol.

Why not the others:
- **A:** H₂ used = 3 × N₂ used.
- **B:** That is the N₂ left.
- **C:** Use the ratio: forming 1 mol NH₃ uses 1.5 mol H₂.

> Use a change table (start / change / equilibrium) with the coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 1 L vessel, 4 mol N₂ and 12 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 2 mol NH₃ is present. How many moles of H₂ remain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"9 mol"},{"key":"b","text":"3 mol"},{"key":"c","text":"11 mol"},{"key":"d","text":"10 mol"}]$j$::jsonb, 'engine:C3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 1 L vessel, 4 mol N₂ and 12 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 2 mol NH₃ is present. How many moles of H₂ remain?$j$ and x.options = $j$[{"key":"a","text":"9 mol"},{"key":"b","text":"3 mol"},{"key":"c","text":"11 mol"},{"key":"d","text":"10 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N₂ used = 1 mol (ratio 1 : 2 with NH₃).
H₂ used = 3 mol → left 9 mol.

Why not the others:
- **B:** That is the N₂ left.
- **C:** H₂ used = 3 × N₂ used.
- **D:** Use the ratio: forming 2 mol NH₃ uses 3 mol H₂.

> Use a change table (start / change / equilibrium) with the coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 1 L vessel, 3 mol N₂ and 9 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 1 mol NH₃ is present. How many moles of H₂ remain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"7.5 mol"},{"key":"b","text":"2.5 mol"},{"key":"c","text":"8 mol"},{"key":"d","text":"8.5 mol"}]$j$::jsonb, 'engine:C3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 1 L vessel, 3 mol N₂ and 9 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 1 mol NH₃ is present. How many moles of H₂ remain?$j$ and x.options = $j$[{"key":"a","text":"7.5 mol"},{"key":"b","text":"2.5 mol"},{"key":"c","text":"8 mol"},{"key":"d","text":"8.5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$N₂ used = 0.5 mol (ratio 1 : 2 with NH₃).
H₂ used = 1.5 mol → left 7.5 mol.

Why not the others:
- **B:** That is the N₂ left.
- **C:** Use the ratio: forming 1 mol NH₃ uses 1.5 mol H₂.
- **D:** H₂ used = 3 × N₂ used.

> Use a change table (start / change / equilibrium) with the coefficient ratio.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 1 L vessel, 2 mol N₂ and 6 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 2 mol NH₃ is present. How many moles of H₂ remain?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 4, $j$[{"key":"a","text":"1 mol"},{"key":"b","text":"3 mol"},{"key":"c","text":"4 mol"},{"key":"d","text":"5 mol"}]$j$::jsonb, 'engine:C3.3.t003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 1 L vessel, 2 mol N₂ and 6 mol H₂ react: N₂ + 3H₂ ⇌ 2NH₃. At equilibrium 2 mol NH₃ is present. How many moles of H₂ remain?$j$ and x.options = $j$[{"key":"a","text":"1 mol"},{"key":"b","text":"3 mol"},{"key":"c","text":"4 mol"},{"key":"d","text":"5 mol"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$N₂ used = 1 mol (ratio 1 : 2 with NH₃).
H₂ used = 3 mol → left 3 mol.

Why not the others:
- **A:** That is the N₂ left.
- **C:** Use the ratio: forming 2 mol NH₃ uses 3 mol H₂.
- **D:** H₂ used = 3 × N₂ used.

> Use a change table (start / change / equilibrium) with the coefficient ratio.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.3.p002', pg_temp.tid('csca_chem', 3, 3), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.3.p002","topic":"C3.3","level":3,"stems":{"pick_true":["Which shows that 2NO₂(g, brown) ⇌ N₂O₄(g, colourless) has reached equilibrium in a closed container of fixed volume?"],"pick_false":[]},"true":[{"text":"The colour stops changing.","why":"[NO₂] is constant."},{"text":"The total pressure stays constant.","why":"Gas moles change in the reaction, so constant P means equilibrium."},{"text":"The average molar mass of the gas stays constant.","why":"n total changes until equilibrium."}],"false":[{"text":"The density of the gas stays constant.","why":"Mass and volume are fixed: density is ALWAYS constant."},{"text":"v(NO₂ used) = 2v(N₂O₄ formed).","why":"Both are forward rates — always true."},{"text":"[NO₂] : [N₂O₄] = 2 : 1.","why":"A ratio at one moment is not a sign of equilibrium."},{"text":"NO₂ and N₂O₄ are both present.","why":"True from the start."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.t001', pg_temp.tid('csca_chem', 3, 4), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C3.4.t001","topic":"C3.4","level":2,"vars":{"n":{"int":[1,4]}},"variants":[{"stems":["In a 25 °C solution, [H⁺] = {=10^(-n)|sci} mol/L. What is [OH⁻]?"],"answer":"10^(n-14)","unit":"mol/L","format":"sci","distractors":[{"expr":"10^(-n)","why":"[OH⁻] = Kw/[H⁺]."},{"expr":"10^(-14)","why":"Divide Kw by [H⁺]."},{"expr":"10^(n-7)","why":"Kw = 10⁻¹⁴, not 10⁻⁷."}],"solution":["[OH⁻] = Kw/[H⁺] = 10⁻¹⁴/{=10^(-n)|sci}.","= {=10^(n-14)|sci} mol/L."]}],"concept":["Kw = [H⁺][OH⁻] = 10⁻¹⁴ (25 °C)."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 25 °C solution, [H⁺] = $1\times10^{-4}$ mol/L. What is [OH⁻]?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1\\times10^{-3}$ mol/L"},{"key":"b","text":"$1\\times10^{-14}$ mol/L"},{"key":"c","text":"$1\\times10^{-10}$ mol/L"},{"key":"d","text":"$1\\times10^{-4}$ mol/L"}]$j$::jsonb, 'engine:C3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 25 °C solution, [H⁺] = $1\times10^{-4}$ mol/L. What is [OH⁻]?$j$ and x.options = $j$[{"key":"a","text":"$1\\times10^{-3}$ mol/L"},{"key":"b","text":"$1\\times10^{-14}$ mol/L"},{"key":"c","text":"$1\\times10^{-10}$ mol/L"},{"key":"d","text":"$1\\times10^{-4}$ mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = Kw/[H⁺] = 10⁻¹⁴/$1\times10^{-4}$.
= $1\times10^{-10}$ mol/L.

Why not the others:
- **A:** Kw = 10⁻¹⁴, not 10⁻⁷.
- **B:** Divide Kw by [H⁺].
- **D:** [OH⁻] = Kw/[H⁺].

> Kw = [H⁺][OH⁻] = 10⁻¹⁴ (25 °C).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 25 °C solution, [H⁺] = $1\times10^{-1}$ mol/L. What is [OH⁻]?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1\\times10^{-14}$ mol/L"},{"key":"b","text":"$1\\times10^{-1}$ mol/L"},{"key":"c","text":"$1\\times10^{-13}$ mol/L"},{"key":"d","text":"$1\\times10^{-6}$ mol/L"}]$j$::jsonb, 'engine:C3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 25 °C solution, [H⁺] = $1\times10^{-1}$ mol/L. What is [OH⁻]?$j$ and x.options = $j$[{"key":"a","text":"$1\\times10^{-14}$ mol/L"},{"key":"b","text":"$1\\times10^{-1}$ mol/L"},{"key":"c","text":"$1\\times10^{-13}$ mol/L"},{"key":"d","text":"$1\\times10^{-6}$ mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = Kw/[H⁺] = 10⁻¹⁴/$1\times10^{-1}$.
= $1\times10^{-13}$ mol/L.

Why not the others:
- **A:** Divide Kw by [H⁺].
- **B:** [OH⁻] = Kw/[H⁺].
- **D:** Kw = 10⁻¹⁴, not 10⁻⁷.

> Kw = [H⁺][OH⁻] = 10⁻¹⁴ (25 °C).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 25 °C solution, [H⁺] = $1\times10^{-2}$ mol/L. What is [OH⁻]?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1\\times10^{-14}$ mol/L"},{"key":"b","text":"$1\\times10^{-2}$ mol/L"},{"key":"c","text":"$1\\times10^{-12}$ mol/L"},{"key":"d","text":"$1\\times10^{-5}$ mol/L"}]$j$::jsonb, 'engine:C3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 25 °C solution, [H⁺] = $1\times10^{-2}$ mol/L. What is [OH⁻]?$j$ and x.options = $j$[{"key":"a","text":"$1\\times10^{-14}$ mol/L"},{"key":"b","text":"$1\\times10^{-2}$ mol/L"},{"key":"c","text":"$1\\times10^{-12}$ mol/L"},{"key":"d","text":"$1\\times10^{-5}$ mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = Kw/[H⁺] = 10⁻¹⁴/$1\times10^{-2}$.
= $1\times10^{-12}$ mol/L.

Why not the others:
- **A:** Divide Kw by [H⁺].
- **B:** [OH⁻] = Kw/[H⁺].
- **D:** Kw = 10⁻¹⁴, not 10⁻⁷.

> Kw = [H⁺][OH⁻] = 10⁻¹⁴ (25 °C).$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In a 25 °C solution, [H⁺] = $1\times10^{-3}$ mol/L. What is [OH⁻]?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"$1\\times10^{-4}$ mol/L"},{"key":"b","text":"$1\\times10^{-14}$ mol/L"},{"key":"c","text":"$1\\times10^{-11}$ mol/L"},{"key":"d","text":"$1\\times10^{-3}$ mol/L"}]$j$::jsonb, 'engine:C3.4.t001', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In a 25 °C solution, [H⁺] = $1\times10^{-3}$ mol/L. What is [OH⁻]?$j$ and x.options = $j$[{"key":"a","text":"$1\\times10^{-4}$ mol/L"},{"key":"b","text":"$1\\times10^{-14}$ mol/L"},{"key":"c","text":"$1\\times10^{-11}$ mol/L"},{"key":"d","text":"$1\\times10^{-3}$ mol/L"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$[OH⁻] = Kw/[H⁺] = 10⁻¹⁴/$1\times10^{-3}$.
= $1\times10^{-11}$ mol/L.

Why not the others:
- **A:** Kw = 10⁻¹⁴, not 10⁻⁷.
- **B:** Divide Kw by [H⁺].
- **D:** [OH⁻] = Kw/[H⁺].

> Kw = [H⁺][OH⁻] = 10⁻¹⁴ (25 °C).$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.p002', pg_temp.tid('csca_chem', 3, 4), 'statement_pool', 3, 'csca', 'en', $j${"kind":"statement_pool","id":"C3.4.p002","topic":"C3.4","level":3,"stems":{"pick_true":["Arrange 0.1 mol/L solutions: which pH order is correct?"],"pick_false":[]},"true":[{"text":"NaOH > Na₂CO₃ > NaCl > NH₄Cl > HCl","why":"Strong base > hydrolysing basic salt > neutral > hydrolysing acidic salt > strong acid."}],"false":[{"text":"Na₂CO₃ > NaOH > NaCl > HCl > NH₄Cl","why":"NaOH is the most basic; HCl the most acidic."},{"text":"NaOH > NaCl > Na₂CO₃ > NH₄Cl > HCl","why":"Na₂CO₃ is basic (pH > 7)."},{"text":"NaOH > Na₂CO₃ > NH₄Cl > NaCl > HCl","why":"NH₄Cl is acidic (pH < 7)."},{"text":"HCl > NH₄Cl > NaCl > Na₂CO₃ > NaOH","why":"This is [H⁺] order, the reverse of pH."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C3.4.q003', pg_temp.tid('csca_chem', 3, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C3.4.q003","topic":"C3.4","level":2,"stems":["Adding a little CH₃COONa solid to CH₃COOH solution:"],"options":["lowers the degree of ionisation of CH₃COOH","raises [H⁺]","lowers the pH","has no effect"],"answer":0,"why_wrong":{"1":"Common-ion effect lowers [H⁺].","2":"pH rises.","3":"Extra CH₃COO⁻ shifts the equilibrium."},"explanation":["Common ion CH₃COO⁻ shifts CH₃COOH ⇌ H⁺ + CH₃COO⁻ left."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Adding a little CH₃COONa solid to CH₃COOH solution:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"lowers the degree of ionisation of CH₃COOH"},{"key":"b","text":"has no effect"},{"key":"c","text":"lowers the pH"},{"key":"d","text":"raises [H⁺]"}]$j$::jsonb, 'engine:C3.4.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 3, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Adding a little CH₃COONa solid to CH₃COOH solution:$j$ and x.options = $j$[{"key":"a","text":"lowers the degree of ionisation of CH₃COOH"},{"key":"b","text":"has no effect"},{"key":"c","text":"lowers the pH"},{"key":"d","text":"raises [H⁺]"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Common ion CH₃COO⁻ shifts CH₃COOH ⇌ H⁺ + CH₃COO⁻ left.

Why not the others:
- **B:** Extra CH₃COO⁻ shifts the equilibrium.
- **C:** pH rises.
- **D:** Common-ion effect lowers [H⁺].$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.1.q002', pg_temp.tid('csca_chem', 4, 1), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C4.1.q002","topic":"C4.1","level":1,"stems":["Which apparatus can be heated DIRECTLY?"],"options":["test tube","beaker","conical flask","volumetric flask"],"answer":0,"why_wrong":{"1":"Beakers need a gauze.","2":"Needs a gauze.","3":"Never heated."},"explanation":["Test tubes, crucibles, evaporating dishes can be heated directly."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.1.p002', pg_temp.tid('csca_chem', 4, 1), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.1.p002","topic":"C4.1","level":2,"stems":{"pick_true":["Which operation in making a standard solution makes the concentration too HIGH?"],"pick_false":["Which operation makes the concentration too LOW?"]},"true":[{"text":"Looking DOWN on the mark when filling the volumetric flask","why":"Too little water added."},{"text":"Transferring the solution while still hot (NaOH)","why":"Volume shrinks on cooling."},{"text":"Weighing with a rusty weight","why":"More solute than intended."}],"false":[{"text":"Not rinsing the beaker into the flask","why":"Solute lost."},{"text":"Looking UP at the mark when filling","why":"Too much water."},{"text":"Adding water past the mark and pouring some out","why":"Solute removed."},{"text":"Spilling a little solution while transferring","why":"Solute lost."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Weighing with a rusty weight"},{"key":"b","text":"Not rinsing the beaker into the flask"},{"key":"c","text":"Spilling a little solution while transferring"},{"key":"d","text":"Looking UP at the mark when filling"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Weighing with a rusty weight"},{"key":"b","text":"Not rinsing the beaker into the flask"},{"key":"c","text":"Spilling a little solution while transferring"},{"key":"d","text":"Looking UP at the mark when filling"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: More solute than intended.

Why not the others:
- **B:** False: Solute lost.
- **C:** False: Solute lost.
- **D:** False: Too much water.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation makes the concentration too LOW?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"b","text":"Transferring the solution while still hot (NaOH)"},{"key":"c","text":"Spilling a little solution while transferring"},{"key":"d","text":"Weighing with a rusty weight"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation makes the concentration too LOW?$j$ and x.options = $j$[{"key":"a","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"b","text":"Transferring the solution while still hot (NaOH)"},{"key":"c","text":"Spilling a little solution while transferring"},{"key":"d","text":"Weighing with a rusty weight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Solute lost.

Why not the others:
- **A:** True: Too little water added.
- **B:** True: Volume shrinks on cooling.
- **D:** True: More solute than intended.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation makes the concentration too LOW?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Transferring the solution while still hot (NaOH)"},{"key":"b","text":"Not rinsing the beaker into the flask"},{"key":"c","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"d","text":"Weighing with a rusty weight"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation makes the concentration too LOW?$j$ and x.options = $j$[{"key":"a","text":"Transferring the solution while still hot (NaOH)"},{"key":"b","text":"Not rinsing the beaker into the flask"},{"key":"c","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"d","text":"Weighing with a rusty weight"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$False: Solute lost.

Why not the others:
- **A:** True: Volume shrinks on cooling.
- **C:** True: Too little water added.
- **D:** True: More solute than intended.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Spilling a little solution while transferring"},{"key":"b","text":"Adding water past the mark and pouring some out"},{"key":"c","text":"Weighing with a rusty weight"},{"key":"d","text":"Not rinsing the beaker into the flask"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Spilling a little solution while transferring"},{"key":"b","text":"Adding water past the mark and pouring some out"},{"key":"c","text":"Weighing with a rusty weight"},{"key":"d","text":"Not rinsing the beaker into the flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: More solute than intended.

Why not the others:
- **A:** False: Solute lost.
- **B:** False: Solute removed.
- **D:** False: Solute lost.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Spilling a little solution while transferring"},{"key":"b","text":"Looking UP at the mark when filling"},{"key":"c","text":"Transferring the solution while still hot (NaOH)"},{"key":"d","text":"Adding water past the mark and pouring some out"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Spilling a little solution while transferring"},{"key":"b","text":"Looking UP at the mark when filling"},{"key":"c","text":"Transferring the solution while still hot (NaOH)"},{"key":"d","text":"Adding water past the mark and pouring some out"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Volume shrinks on cooling.

Why not the others:
- **A:** False: Solute lost.
- **B:** False: Too much water.
- **D:** False: Solute removed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Looking UP at the mark when filling"},{"key":"b","text":"Spilling a little solution while transferring"},{"key":"c","text":"Not rinsing the beaker into the flask"},{"key":"d","text":"Looking DOWN on the mark when filling the volumetric flask"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Looking UP at the mark when filling"},{"key":"b","text":"Spilling a little solution while transferring"},{"key":"c","text":"Not rinsing the beaker into the flask"},{"key":"d","text":"Looking DOWN on the mark when filling the volumetric flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Too little water added.

Why not the others:
- **A:** False: Too much water.
- **B:** False: Solute lost.
- **C:** False: Solute lost.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Looking UP at the mark when filling"},{"key":"b","text":"Weighing with a rusty weight"},{"key":"c","text":"Adding water past the mark and pouring some out"},{"key":"d","text":"Not rinsing the beaker into the flask"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Looking UP at the mark when filling"},{"key":"b","text":"Weighing with a rusty weight"},{"key":"c","text":"Adding water past the mark and pouring some out"},{"key":"d","text":"Not rinsing the beaker into the flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: More solute than intended.

Why not the others:
- **A:** False: Too much water.
- **C:** False: Solute removed.
- **D:** False: Solute lost.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Looking UP at the mark when filling"},{"key":"b","text":"Adding water past the mark and pouring some out"},{"key":"c","text":"Not rinsing the beaker into the flask"},{"key":"d","text":"Transferring the solution while still hot (NaOH)"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Looking UP at the mark when filling"},{"key":"b","text":"Adding water past the mark and pouring some out"},{"key":"c","text":"Not rinsing the beaker into the flask"},{"key":"d","text":"Transferring the solution while still hot (NaOH)"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Volume shrinks on cooling.

Why not the others:
- **A:** False: Too much water.
- **B:** False: Solute removed.
- **C:** False: Solute lost.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Weighing with a rusty weight"},{"key":"b","text":"Spilling a little solution while transferring"},{"key":"c","text":"Looking UP at the mark when filling"},{"key":"d","text":"Adding water past the mark and pouring some out"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Weighing with a rusty weight"},{"key":"b","text":"Spilling a little solution while transferring"},{"key":"c","text":"Looking UP at the mark when filling"},{"key":"d","text":"Adding water past the mark and pouring some out"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: More solute than intended.

Why not the others:
- **B:** False: Solute lost.
- **C:** False: Too much water.
- **D:** False: Solute removed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Adding water past the mark and pouring some out"},{"key":"b","text":"Looking UP at the mark when filling"},{"key":"c","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"d","text":"Not rinsing the beaker into the flask"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Adding water past the mark and pouring some out"},{"key":"b","text":"Looking UP at the mark when filling"},{"key":"c","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"d","text":"Not rinsing the beaker into the flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$True: Too little water added.

Why not the others:
- **A:** False: Solute removed.
- **B:** False: Too much water.
- **D:** False: Solute lost.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation makes the concentration too LOW?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"b","text":"Weighing with a rusty weight"},{"key":"c","text":"Transferring the solution while still hot (NaOH)"},{"key":"d","text":"Adding water past the mark and pouring some out"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation makes the concentration too LOW?$j$ and x.options = $j$[{"key":"a","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"b","text":"Weighing with a rusty weight"},{"key":"c","text":"Transferring the solution while still hot (NaOH)"},{"key":"d","text":"Adding water past the mark and pouring some out"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$False: Solute removed.

Why not the others:
- **A:** True: Too little water added.
- **B:** True: More solute than intended.
- **C:** True: Volume shrinks on cooling.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation makes the concentration too LOW?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Weighing with a rusty weight"},{"key":"b","text":"Transferring the solution while still hot (NaOH)"},{"key":"c","text":"Looking UP at the mark when filling"},{"key":"d","text":"Looking DOWN on the mark when filling the volumetric flask"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation makes the concentration too LOW?$j$ and x.options = $j$[{"key":"a","text":"Weighing with a rusty weight"},{"key":"b","text":"Transferring the solution while still hot (NaOH)"},{"key":"c","text":"Looking UP at the mark when filling"},{"key":"d","text":"Looking DOWN on the mark when filling the volumetric flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["c"]'::jsonb, $j$False: Too much water.

Why not the others:
- **A:** True: More solute than intended.
- **B:** True: Volume shrinks on cooling.
- **D:** True: Too little water added.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Not rinsing the beaker into the flask"},{"key":"b","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"c","text":"Spilling a little solution while transferring"},{"key":"d","text":"Adding water past the mark and pouring some out"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Not rinsing the beaker into the flask"},{"key":"b","text":"Looking DOWN on the mark when filling the volumetric flask"},{"key":"c","text":"Spilling a little solution while transferring"},{"key":"d","text":"Adding water past the mark and pouring some out"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Too little water added.

Why not the others:
- **A:** False: Solute lost.
- **C:** False: Solute lost.
- **D:** False: Solute removed.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Spilling a little solution while transferring"},{"key":"b","text":"Transferring the solution while still hot (NaOH)"},{"key":"c","text":"Looking UP at the mark when filling"},{"key":"d","text":"Not rinsing the beaker into the flask"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Spilling a little solution while transferring"},{"key":"b","text":"Transferring the solution while still hot (NaOH)"},{"key":"c","text":"Looking UP at the mark when filling"},{"key":"d","text":"Not rinsing the beaker into the flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["b"]'::jsonb, $j$True: Volume shrinks on cooling.

Why not the others:
- **A:** False: Solute lost.
- **C:** False: Too much water.
- **D:** False: Solute lost.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Transferring the solution while still hot (NaOH)"},{"key":"b","text":"Adding water past the mark and pouring some out"},{"key":"c","text":"Not rinsing the beaker into the flask"},{"key":"d","text":"Spilling a little solution while transferring"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Transferring the solution while still hot (NaOH)"},{"key":"b","text":"Adding water past the mark and pouring some out"},{"key":"c","text":"Not rinsing the beaker into the flask"},{"key":"d","text":"Spilling a little solution while transferring"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$True: Volume shrinks on cooling.

Why not the others:
- **B:** False: Solute removed.
- **C:** False: Solute lost.
- **D:** False: Solute lost.$j$ from q;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Which operation in making a standard solution makes the concentration too HIGH?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"Looking UP at the mark when filling"},{"key":"b","text":"Spilling a little solution while transferring"},{"key":"c","text":"Adding water past the mark and pouring some out"},{"key":"d","text":"Looking DOWN on the mark when filling the volumetric flask"}]$j$::jsonb, 'engine:C4.1.p002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 1) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Which operation in making a standard solution makes the concentration too HIGH?$j$ and x.options = $j$[{"key":"a","text":"Looking UP at the mark when filling"},{"key":"b","text":"Spilling a little solution while transferring"},{"key":"c","text":"Adding water past the mark and pouring some out"},{"key":"d","text":"Looking DOWN on the mark when filling the volumetric flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$True: Too little water added.

Why not the others:
- **A:** False: Too much water.
- **B:** False: Solute lost.
- **C:** False: Solute removed.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.2.t001', pg_temp.tid('csca_chem', 4, 2), 'template', 2, 'csca', 'en', $j${"kind":"template","id":"C4.2.t001","topic":"C4.2","level":2,"contexts":[{"g":"CO₂","M":44,"ok":"mouth up (gas is heavier than air)","no":"mouth down (gas is lighter than air)"},{"g":"NH₃","M":17,"ok":"mouth down (gas is lighter than air)","no":"mouth up (gas is heavier than air)"},{"g":"Cl₂","M":71,"ok":"mouth up (gas is heavier than air)","no":"mouth down (gas is lighter than air)"},{"g":"H₂","M":2,"ok":"mouth down (gas is lighter than air)","no":"mouth up (gas is heavier than air)"},{"g":"O₂","M":32,"ok":"mouth up (gas is heavier than air)","no":"mouth down (gas is lighter than air)"},{"g":"SO₂","M":64,"ok":"mouth up (gas is heavier than air)","no":"mouth down (gas is lighter than air)"},{"g":"CH₄","M":16,"ok":"mouth down (gas is lighter than air)","no":"mouth up (gas is heavier than air)"},{"g":"HCl","M":36.5,"ok":"mouth up (gas is heavier than air)","no":"mouth down (gas is lighter than air)"}],"variants":[{"stems":["{g} (M = {M}) is collected by displacing air. Which way should the collecting container face?"],"answer_text":"{ok}","distractors":[{"text":"{no}","why":"Compare M with air (≈ 29)."},{"text":"either way, it does not matter","why":"A gas lighter than air escapes from an upright container; a heavier one from an upside-down one."},{"text":"only over water, never by air displacement","why":"Air displacement works when M differs clearly from 29."}],"solution":["Air ≈ 29 g/mol; {g} = {M}.","Heavier gases sink: mouth up. Lighter gases rise: mouth down."]}],"concept":["M > 29 → mouth up; M < 29 → mouth down."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.2.q003', pg_temp.tid('csca_chem', 4, 2), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.2.q003","topic":"C4.2","level":2,"stems":["Lab chlorine (from MnO₂ + conc. HCl) is passed through two bottles before collection. In order, they should contain:"],"options":["saturated NaCl solution, then concentrated H₂SO₄","concentrated H₂SO₄, then saturated NaCl solution","NaOH solution, then concentrated H₂SO₄","water, then soda lime"],"answer":0,"why_wrong":{"1":"Dry LAST, or the gas picks up water again.","2":"NaOH absorbs Cl₂ itself.","3":"Soda lime absorbs Cl₂."},"explanation":["Remove HCl (brine), then dry (conc. H₂SO₄); waste gas into NaOH."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$Lab chlorine (from MnO₂ + conc. HCl) is passed through two bottles before collection. In order, they should contain:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"saturated NaCl solution, then concentrated H₂SO₄"},{"key":"b","text":"concentrated H₂SO₄, then saturated NaCl solution"},{"key":"c","text":"NaOH solution, then concentrated H₂SO₄"},{"key":"d","text":"water, then soda lime"}]$j$::jsonb, 'engine:C4.2.q003', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 2) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$Lab chlorine (from MnO₂ + conc. HCl) is passed through two bottles before collection. In order, they should contain:$j$ and x.options = $j$[{"key":"a","text":"saturated NaCl solution, then concentrated H₂SO₄"},{"key":"b","text":"concentrated H₂SO₄, then saturated NaCl solution"},{"key":"c","text":"NaOH solution, then concentrated H₂SO₄"},{"key":"d","text":"water, then soda lime"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$Remove HCl (brine), then dry (conc. H₂SO₄); waste gas into NaOH.

Why not the others:
- **B:** Dry LAST, or the gas picks up water again.
- **C:** NaOH absorbs Cl₂ itself.
- **D:** Soda lime absorbs Cl₂.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.2.q004', pg_temp.tid('csca_chem', 4, 2), 'theory', 1, 'csca', 'en', $j${"kind":"theory","id":"C4.2.q004","topic":"C4.2","level":1,"stems":["Which gas turns moist starch–KI paper blue?"],"options":["Cl₂","NH₃","CO₂","H₂"],"answer":0,"why_wrong":{"1":"Turns red litmus blue.","2":"Turns limewater milky.","3":"Pops."},"explanation":["Cl₂ + 2I⁻ → 2Cl⁻ + I₂; I₂ turns starch blue."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.3.q002', pg_temp.tid('csca_chem', 4, 3), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.3.q002","topic":"C4.3","level":2,"stems":["In distillation, the thermometer bulb should be:"],"options":["level with the side arm of the flask","in the liquid","at the top of the condenser","in the receiving flask"],"answer":0,"why_wrong":{"1":"Measures liquid T, not vapour T.","2":"Wrong place.","3":"Wrong place."},"explanation":["It measures the temperature of the vapour that distils."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In distillation, the thermometer bulb should be:$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"level with the side arm of the flask"},{"key":"b","text":"in the liquid"},{"key":"c","text":"at the top of the condenser"},{"key":"d","text":"in the receiving flask"}]$j$::jsonb, 'engine:C4.3.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 3) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In distillation, the thermometer bulb should be:$j$ and x.options = $j$[{"key":"a","text":"level with the side arm of the flask"},{"key":"b","text":"in the liquid"},{"key":"c","text":"at the top of the condenser"},{"key":"d","text":"in the receiving flask"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["a"]'::jsonb, $j$It measures the temperature of the vapour that distils.

Why not the others:
- **B:** Measures liquid T, not vapour T.
- **C:** Wrong place.
- **D:** Wrong place.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.3.p002', pg_temp.tid('csca_chem', 4, 3), 'statement_pool', 2, 'csca', 'en', $j${"kind":"statement_pool","id":"C4.3.p002","topic":"C4.3","level":2,"stems":{"pick_true":["Which method removes the impurity (in brackets) correctly?"],"pick_false":["Which method is NOT correct?"]},"true":[{"text":"CO₂ (HCl): pass through saturated NaHCO₃ solution","why":"HCl reacts; CO₂ does not."},{"text":"Cu powder (Fe powder): add dilute HCl, filter","why":"Fe dissolves."},{"text":"NaCl solution (Na₂CO₃): add dilute HCl until no more gas","why":"Changes impurity into NaCl."},{"text":"FeCl₂ solution (FeCl₃): add excess Fe powder, filter","why":"2Fe³⁺ + Fe → 3Fe²⁺."},{"text":"N₂ (O₂): pass over hot copper","why":"2Cu + O₂ → 2CuO."}],"false":[{"text":"CO₂ (HCl): pass through NaOH solution","why":"NaOH absorbs CO₂ too."},{"text":"FeCl₃ (FeCl₂): add Fe powder","why":"Turns FeCl₃ into FeCl₂ — the wrong way."},{"text":"NaCl (Na₂CO₃): add dilute H₂SO₄","why":"Adds a new impurity, Na₂SO₄."},{"text":"CO₂ (CO): burn it in the air","why":"CO cannot burn in mostly CO₂; use hot CuO."}]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.4.q002', pg_temp.tid('csca_chem', 4, 4), 'theory', 2, 'csca', 'en', $j${"kind":"theory","id":"C4.4.q002","topic":"C4.4","level":2,"stems":["In the contact process, why is SO₃ absorbed in 98% H₂SO₄ instead of water?"],"options":["SO₃ + water forms a fine acid mist that is hard to absorb","water does not react with SO₃","98% H₂SO₄ is cheaper than water","it raises the equilibrium yield of SO₃"],"answer":0,"why_wrong":{"1":"SO₃ reacts very violently with water.","2":"Cost is not the reason.","3":"Absorption is after the reactor."},"explanation":["The heat makes an acid mist; absorbing in conc. H₂SO₄ avoids it."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
with q as (insert into questions (body, format, lang, chapter_id, topic_id, standard, difficulty, options, source_note, review_status) select $j$In the contact process, why is SO₃ absorbed in 98% H₂SO₄ instead of water?$j$, 'mcq', 'en', t.chapter_id, t.id, 'csca', 3, $j$[{"key":"a","text":"98% H₂SO₄ is cheaper than water"},{"key":"b","text":"it raises the equilibrium yield of SO₃"},{"key":"c","text":"water does not react with SO₃"},{"key":"d","text":"SO₃ + water forms a fine acid mist that is hard to absorb"}]$j$::jsonb, 'engine:C4.4.q002', 'approved' from topics t where t.id = pg_temp.tid('csca_chem', 4, 4) and not exists (select 1 from questions x where x.topic_id = t.id and x.body = $j$In the contact process, why is SO₃ absorbed in 98% H₂SO₄ instead of water?$j$ and x.options = $j$[{"key":"a","text":"98% H₂SO₄ is cheaper than water"},{"key":"b","text":"it raises the equilibrium yield of SO₃"},{"key":"c","text":"water does not react with SO₃"},{"key":"d","text":"SO₃ + water forms a fine acid mist that is hard to absorb"}]$j$::jsonb) returning id) insert into question_keys (question_id, correct, explanation) select id, '["d"]'::jsonb, $j$The heat makes an acid mist; absorbing in conc. H₂SO₄ avoids it.

Why not the others:
- **A:** Cost is not the reason.
- **B:** Absorption is after the reactor.
- **C:** SO₃ reacts very violently with water.$j$ from q;
insert into qgen_items (id, topic_id, kind, level, standard, lang, data) values ('C4.4.q003', pg_temp.tid('csca_chem', 4, 4), 'theory', 3, 'csca', 'en', $j${"kind":"theory","id":"C4.4.q003","topic":"C4.4","level":3,"stems":["For 2SO₂ + O₂ ⇌ 2SO₃ (exothermic), industry uses normal pressure rather than high pressure mainly because:"],"options":["the conversion is already high at normal pressure, so high pressure is not worth the cost","high pressure lowers the yield","the catalyst only works at normal pressure","high pressure makes the reaction slower"],"answer":0,"why_wrong":{"1":"Higher pressure would RAISE the yield (3 → 2 moles).","2":"V₂O₅ works at any pressure.","3":"Higher pressure speeds it up."},"explanation":["~90%+ conversion at 1 atm; extra equipment cost isn't worth it."]}$j$::jsonb) on conflict (id) do update set data = excluded.data, topic_id = excluded.topic_id, level = excluded.level;
