import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 75. Hahn–Banach implies existence of support functionals at boundary points
lemma exists_support_functional_at_boundary {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (C : Set E) (hC : Convex 𝕜 C) (hc : IsClosed C) (x : E) (hx : x ∈ frontier C) :
    ∃ f : StrongDual 𝕜 E, ∃ r : 𝕜,
      re (f x) = re r ∧ ∀ y ∈ C, re (f y) ≤ re r := by
  sorry
