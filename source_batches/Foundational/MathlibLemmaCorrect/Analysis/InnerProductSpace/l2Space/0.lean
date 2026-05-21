import Mathlib

theorem lp.inner_single_left_real {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] [DecidableEq ι]
    (i : ι) (a : G i) (f : lp G 2) :
    ⟪lp.single 2 i a, f⟫_ℝ = ⟪a, f i⟫_ℝ := by
  sorry
