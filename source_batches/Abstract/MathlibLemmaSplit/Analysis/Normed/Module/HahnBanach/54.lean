import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 55. Existence of dual unit vector orthogonal to given finite set (via annihilator)
lemma exists_dual_vector_orthogonal_finset {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (s : Finset E) (hs : ¬span 𝕜 (s : Set E) = ⊤) :
    ∃ f : StrongDual 𝕜 E, ‖f‖ = 1 ∧ ∀ x ∈ (s : Set E), f x = 0 := by
  sorry
