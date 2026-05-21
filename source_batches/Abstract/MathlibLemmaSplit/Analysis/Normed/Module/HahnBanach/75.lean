import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 76. StrongDual separates point and closed convex set when dist positive
lemma exists_dual_separating_point_closed_convex {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (C : Set E) (hC : IsClosed C) (hconv : Convex 𝕜 C)
    {x : E} (hx : dist x C > 0) :
    ∃ f : StrongDual 𝕜 E, ‖f‖ = 1 ∧
      ∀ y ∈ C, re (f y) ≤ re (f x) - dist x C := by
  sorry
