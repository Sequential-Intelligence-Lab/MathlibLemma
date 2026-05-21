import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 42. Dual vector on line is unique up to scalar
lemma exists_scalar_multiple_dual_vector {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (x : E) (h : x ≠ 0) :
    ∀ g₁ g₂ : StrongDual 𝕜 E, g₁ x ≠ 0 → g₂ x ≠ 0 →
      (∃ c : 𝕜, g₂ = c • g₁) := by
  sorry
