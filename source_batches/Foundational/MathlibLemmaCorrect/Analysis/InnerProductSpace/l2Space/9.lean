import Mathlib

theorem lp.orthogonal_singleton_iff {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*} [DecidableEq ι]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) (i : ι) (x : G i) :
    ⟪f, lp.single 2 i x⟫ = 0 ↔ ⟪f i, x⟫ = 0 := by
  sorry
