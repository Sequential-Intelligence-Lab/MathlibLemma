import Mathlib

theorem lp.inner_symm_iff_real_inner_eq {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] (f g : lp G 2) :
    ⟪f, g⟫_ℝ = ⟪g, f⟫_ℝ := by
  sorry
