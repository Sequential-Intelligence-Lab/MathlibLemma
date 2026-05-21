import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 59. Hahn–Banach for norms defined by family of seminorms
lemma exists_extension_of_family_seminorms {𝕜 E : Type*} [IsROrC 𝕜]
    [AddGroup E] [Module 𝕜 E]
    (p : Submodule 𝕜 E) (f : p →ₗ[𝕜] 𝕜)
    (ps : ι → E → ℝ) (hsub : ∀ x, ‖f x‖ ≤ (⨆ i, ps i x.1)) :
    ∃ g : E →ₗ[𝕜] 𝕜, ∀ x : p, g x = f x := by
  sorry
