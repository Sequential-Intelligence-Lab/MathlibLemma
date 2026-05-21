import Mathlib

theorem lp.inner_single_single [DecidableEq ι] {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (i j : ι) (x : G i) (y : G j) :
    ⟪lp.single 2 i x, lp.single 2 j y⟫ = if h : i = j then ⟪cast (by subst h) x, y⟫ else 0 := by
  sorry
