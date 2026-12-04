import PEqualNP.Defs

set_option maxHeartbeats 4000000 in
theorem PEqualNP.Outside.R_meta_7870_4
    (hGeometry : let x1 : Type := Fin (13 : ℕ); have x2 : Finset x1 := {(0 : x1), (1 : x1), (3 : x1), (9 : x1)}; let x3 : x1 → x1 → Prop := fun (x3 x4 : x1) => ∃ x5 ∈ x2, x3 = x4 + x5; let x4 : Finset x1 → x1 → Prop := fun (x4 : Finset x1) (x5 : x1) => ∀ x6 ∈ x4, ¬x3 x6 x5; let x5 : Type := Fin (26 : ℕ) → Bool; have x6 : x1 → x1 → Fin (26 : ℕ) → Bool := fun (x6 x7 : x1) (x8 : Fin (26 : ℕ)) => Decidable.decide (x8 = Fin.castAdd (13 : ℕ) x6 ∨ x8 = Fin.natAdd (13 : ℕ) x7); have x7 : Finset x1 → Fin (26 : ℕ) → Bool := fun (x7 : Finset x1) (x8 : Fin (26 : ℕ)) => Decidable.decide ((∃ x9 ∈ x7, x8 = Fin.castAdd (13 : ℕ) x9) ∨ ∃ (x9 : Fin (13 : ℕ)), x8 = Fin.natAdd (13 : ℕ) x9 ∧ x4 x7 x9); have x8 : Finset x1 → Prop := fun (x8 : Finset x1) => (∀ x9 ∉ x8, ∃ (x11 : x1), x4 x8 x11 ∧ x3 x9 x11) ∧ ((∃ (x9 : x1), ∀ x10 ∈ x8, x3 x10 x9) ∨ ∃ (x9 : x1), ∀ (x10 : x1), x4 x8 x10 → x3 x9 x10);
  let test : (Fin 26 → Bool) → Prop := fun v =>
      ∃ m ∈ ([67100672, 25018369, 7962627, 24444933, 23871497, 6815755, 22839313, 20529185, 18350129, 24166465, 4489361, 2179233, 6291663, 20971869, 4227539, 17826421, 16794473, 2163879, 16779133, 8191] : List ℕ), ∃ k : Fin 13,
        v = fun p => m.testBit (13 * (p.val / 13) + ((p.val % 13 + 13 - k.val) % 13))
  ∀ v, (∃ S, x8 S ∧ x7 S = v) ↔ test v)
    (hTrace : let test : (Fin 26 → Bool) → Prop := fun v =>
      ∃ m ∈ ([67100672, 25018369, 7962627, 24444933, 23871497, 6815755, 22839313, 20529185, 18350129, 24166465, 4489361, 2179233, 6291663, 20971869, 4227539, 17826421, 16794473, 2163879, 16779133, 8191] : List ℕ), ∃ k : Fin 13,
        v = fun p => m.testBit (13 * (p.val / 13) + ((p.val % 13 + 13 - k.val) % 13))
    ∀ (C : PEqualNP.CircuitLowerBounds.Circuit) (P : Finset (ℕ × ℕ)),
    let w := fun (i : ℕ) (v : Fin 26 → Bool) => (C.wires (List.ofFn v ++ [true,false])).getD i false
    let pair := fun (q : ℕ × ℕ) v => w q.1 v || w q.2 v
    let directions : Finset (Fin 13) := {0,1,3,9}
    let allPos := fun (f : (Fin 26 → Bool) → Bool) =>
      ∀ i j : Fin 13, (∃ d ∈ directions, i = j + d) →
      f (fun p => decide (p = Fin.castAdd 13 i ∨ p = Fin.natAdd 13 j)) = true
    PEqualNP.MetaComplexity.Monotone2 C → 2 ≤ P.card → P.card ≤ 22 →
    20 ≤ ((Finset.range C.size).filter fun i => (PEqualNP.MetaComplexity.NestedCover.gateAt C i).op.eval [false,true] = true).card →
    (∀ q ∈ P, allPos (pair q) ∧ ¬allPos (w q.1) ∧ ¬allPos (w q.2)) →
    (∀ v, test v → ∃ q ∈ P, pair q v ≠ true) →
    (∃ f : (↑P : Type) → (Fin 26 → Bool), Function.Injective f ∧
      ∀ q, test (f q) ∧ ∀ r : (↑P : Type), (pair r (f q) ≠ true ↔ r = q)) →
    65 ≤ C.size + 2 * P.card) :
    (let x1 : Type := Fin (13 : ℕ); have x2 : Finset x1 := {(0 : x1), (1 : x1), (3 : x1), (9 : x1)}; let x3 : x1 → x1 → Prop := fun (x3 x4 : x1) => ∃ x5 ∈ x2, x3 = x4 + x5; let x4 : Finset x1 → x1 → Prop := fun (x4 : Finset x1) (x5 : x1) => ∀ x6 ∈ x4, ¬x3 x6 x5; let x5 : Type := Fin (26 : ℕ) → Bool; have x6 : x1 → x1 → Fin (26 : ℕ) → Bool := fun (x6 x7 : x1) (x8 : Fin (26 : ℕ)) => Decidable.decide (x8 = Fin.castAdd (13 : ℕ) x6 ∨ x8 = Fin.natAdd (13 : ℕ) x7); have x7 : Finset x1 → Fin (26 : ℕ) → Bool := fun (x7 : Finset x1) (x8 : Fin (26 : ℕ)) => Decidable.decide ((∃ x9 ∈ x7, x8 = Fin.castAdd (13 : ℕ) x9) ∨ ∃ (x9 : Fin (13 : ℕ)), x8 = Fin.natAdd (13 : ℕ) x9 ∧ x4 x7 x9); have x8 : Finset x1 → Prop := fun (x8 : Finset x1) => (∀ x9 ∉ x8, ∃ (x11 : x1), x4 x8 x11 ∧ x3 x9 x11) ∧ ((∃ (x9 : x1), ∀ x10 ∈ x8, x3 x10 x9) ∨ ∃ (x9 : x1), ∀ (x10 : x1), x4 x8 x10 → x3 x9 x10); ∀ (x9 : PEqualNP.CircuitLowerBounds.Circuit),   PEqualNP.MetaComplexity.Monotone2 x9 →     have x11 : ℕ → x5 → Bool := fun (x11 : ℕ) (x12 : x5) => (x9.wires (List.ofFn x12 ++ [Bool.true, Bool.false])).getD x11 Bool.false;     have x12 : (x5 → Bool) → Prop := fun (x12 : x5 → Bool) => ∀ (x13 x14 : x1), x3 x13 x14 → x12 (x6 x13 x14) = Bool.true;     have x13 : ℕ × ℕ → x5 → Bool := fun (x13 : ℕ × ℕ) (x14 : x5) => x11 x13.1 x14 || x11 x13.2 x14;     have x14 : Finset (ℕ × ℕ) → Prop := fun (x14 : Finset (ℕ × ℕ)) => ∀ (x15 : Finset x1), x8 x15 → ∃ x17 ∈ x14, ¬x13 x17 (x7 x15) = Bool.true;     ∀ (x15 : Finset (ℕ × ℕ)), (2 : ℕ) ≤ x15.card → x9.size + (2 : ℕ) * x15.card ≤ (64 : ℕ) → (∀ x18 ∈ x15, x12 (x13 x18) ∧ ¬x12 (x11 x18.1) ∧ ¬x12 (x11 x18.2)) → x14 x15 → (20 : ℕ) ≤ {x20 ∈ Finset.range x9.size | (PEqualNP.MetaComplexity.NestedCover.gateAt x9 x20).op.eval [Bool.false, Bool.true] = Bool.true}.card → x15.card ≤ (22 : ℕ) → (∀ x22 ∈ x15, ¬x14 (x15.erase x22)) → False) := by

  classical
  intro V D inc avoid X pos neg deg C hC wire allPos pair cover P hminSize hbudget hpos hcover hor hmax hminimal
  let test : (Fin 26 → Bool) → Prop := fun v =>
      ∃ m ∈ ([67100672, 25018369, 7962627, 24444933, 23871497, 6815755, 22839313, 20529185, 18350129, 24166465, 4489361, 2179233, 6291663, 20971869, 4227539, 17826421, 16794473, 2163879, 16779133, 8191] : List ℕ), ∃ k : Fin 13,
        v = fun p => m.testBit (13 * (p.val / 13) + ((p.val % 13 + 13 - k.val) % 13))
  have hg : ∀ v : X, (∃ S, deg S ∧ neg S = v) ↔ test v := hGeometry
  have hfull : ∀ v : X, test v → ∃ q ∈ P, pair q v ≠ true := by
    intro v hv
    obtain ⟨S, hs, rfl⟩ := (hg v).2 hv
    exact hcover S hs
  have hpriv (q : (↑P : Type)) :
      ∃ v : X, test v ∧ ∀ r : (↑P : Type), (pair r v ≠ true ↔ r = q) := by
    have hnot := hminimal q q.property
    change ¬(∀ S, deg S → ∃ r ∈ P.erase q.val, pair r (neg S) ≠ true) at hnot
    push_neg at hnot
    obtain ⟨S, hs, hall⟩ := hnot
    refine ⟨neg S, (hg _).1 ⟨S, hs, rfl⟩, ?_⟩
    obtain ⟨a, ha, hzero⟩ := hcover S hs
    have heq : a = q.val := by
      by_contra hn
      exact hzero (hall a (Finset.mem_erase.mpr ⟨hn, ha⟩))
    subst a
    intro r
    constructor
    · intro hz
      by_contra hn
      exact hz (hall r (Finset.mem_erase.mpr ⟨fun he => hn (Subtype.ext he), r.property⟩))
    · rintro rfl
      exact hzero
  choose f hf huniq using hpriv
  have hinj : Function.Injective f := by
    intro a b heq
    have ha := (huniq a a).2 rfl
    rw [heq] at ha
    exact (huniq b a).1 ha
  have lower := hTrace C P hC hminSize hmax hor hpos hfull ⟨f,hinj,fun q => ⟨hf q,huniq q⟩⟩
  omega
