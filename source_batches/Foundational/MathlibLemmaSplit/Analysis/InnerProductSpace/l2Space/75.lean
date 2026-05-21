import Mathlib

theorem lp.inner_nonneg_real_iff_eq_zero {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace ℝ (G i)]
    (f : lp G 2) : ⟪f, f⟫_ℝ = 0 ↔ f = 0 := by
  sorry
