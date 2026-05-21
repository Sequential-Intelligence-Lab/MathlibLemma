import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 98. StrongDual separates points of completion
lemma StrongDual.separates_points_completion {𝕜 E : Type*} [IsROrC 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E] :
    ∀ x y : UniformSpace.Completion E, x ≠ y →
      ∃ f : StrongDual 𝕜 (UniformSpace.Completion E), f x ≠ f y := by
  sorry
