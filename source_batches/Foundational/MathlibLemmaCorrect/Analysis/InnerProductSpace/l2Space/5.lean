import Mathlib

theorem lp.inner_eq_tsum_real {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] (f g : lp G 2) :
    ⟪f, g⟫_ℝ = ∑' i, ⟪f i, g i⟫_ℝ := by
  sorry
