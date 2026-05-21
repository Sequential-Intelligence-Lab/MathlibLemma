import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 65. Existence of dual basis from basis via Hahn–Banach
lemma Basis.exists_dual_strongDual {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {ι : Type*} (b : Basis ι 𝕜 E) :
    ∃ (b' : ι → StrongDual 𝕜 E),
      (∀ i j, b' i (b j) = if i = j then 1 else 0) := by
  sorry
