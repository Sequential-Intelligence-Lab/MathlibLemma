import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 87. Existence of dual vector with prescribed value on affine subspace
lemma exists_dual_on_affine_subspace {𝕜 E : Type*} [IsROrC 𝕜]
    [AddGroup E] [Module 𝕜 E]
    (Q : AffineSubspace 𝕜 E) (f : Q →ᵃ[𝕜] 𝕜) :
    ∃ g : E →ₗ[𝕜] 𝕜, ∀ x : Q, g x = f x := by
  sorry
