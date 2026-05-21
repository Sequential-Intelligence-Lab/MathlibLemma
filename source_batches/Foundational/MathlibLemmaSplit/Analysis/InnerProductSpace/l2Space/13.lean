import Mathlib

theorem lp.inner_nonneg_real_self {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] (f : lp G 2) :
    0 ≤ ⟪f, f⟫_ℝ := by
  sorry
