import Mathlib

theorem lp.inner_eq_zero_iff_norm_eq_zero {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) :
    ⟪f, f⟫ = 0 ↔ ‖f‖ = 0 := by
  sorry
