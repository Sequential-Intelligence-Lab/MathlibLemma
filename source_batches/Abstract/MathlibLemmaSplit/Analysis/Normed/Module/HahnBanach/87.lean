import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 88. Existence of dual norming functional for convex function (placeholder)
lemma exists_dual_norming_subgradient {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (φ : E → ℝ) (hconv : Convex 𝕜 φ) (hx : Differentiable 𝕜 φ) :
    ∃ f : StrongDual 𝕜 E, True := by
  sorry
