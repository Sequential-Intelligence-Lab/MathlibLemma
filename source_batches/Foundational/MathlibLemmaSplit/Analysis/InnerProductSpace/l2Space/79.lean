import Mathlib

theorem lp.inner_eq_zero_of_orthogonal {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    {f g : lp G 2}
    (h : ∀ i, ⟪f i, g i⟫ = 0) :
    ⟪f, g⟫ = 0 := by
  sorry
