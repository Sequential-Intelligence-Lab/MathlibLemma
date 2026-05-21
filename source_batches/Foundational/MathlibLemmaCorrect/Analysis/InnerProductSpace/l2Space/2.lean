import Mathlib

theorem lp.inner_eq_zero_of_orthogonal_support {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    [DecidableEq ι] {f g : lp G 2} (h : Disjoint (Function.support f) (Function.support g)) :
    ⟪f, g⟫ = (0 : 𝕜) := by
  sorry
