import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 94. StrongDual separates points from closed convex cone interior
lemma exists_dual_separating_from_cone_interior {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (K : Set E) (hcone : ConvexCone 𝕜 K) (hclosed : IsClosed K)
    {x : E} (hx : x ∉ interior K) :
    ∃ f : StrongDual 𝕜 E, ∀ y ∈ K, re (f y) ≤ re (f x) := by
  sorry
