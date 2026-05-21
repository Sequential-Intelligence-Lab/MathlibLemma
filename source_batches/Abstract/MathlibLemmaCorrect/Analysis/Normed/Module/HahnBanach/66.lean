import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 67. Uniqueness of dual basis in StrongDual
lemma Basis.dual_strongDual_unique {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {ι : Type*} (b : Basis ι 𝕜 E)
    (b₁ b₂ : ι → StrongDual 𝕜 E)
    (hb₁ : ∀ i j, b₁ i (b j) = if i = j then 1 else 0)
    (hb₂ : ∀ i j, b₂ i (b j) = if i = j then 1 else 0) :
    b₁ = b₂ := by
  sorry
