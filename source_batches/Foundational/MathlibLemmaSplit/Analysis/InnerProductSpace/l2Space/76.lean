import Mathlib

theorem lp.inner_eq_zero_of_norm_eq_zero {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) (hf : ‖f‖ = 0) :
    ⟪f, f⟫ = 0 := by
  sorry
