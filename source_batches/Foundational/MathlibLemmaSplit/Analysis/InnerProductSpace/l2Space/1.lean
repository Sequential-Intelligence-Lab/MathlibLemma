import Mathlib

theorem lp.inner_single_right_real {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] [DecidableEq ι]
    (i : ι) (a : G i) (f : lp G 2) :
    ⟪f, lp.single 2 i a⟫_ℝ = ⟪f i, a⟫_ℝ := by
  sorry
