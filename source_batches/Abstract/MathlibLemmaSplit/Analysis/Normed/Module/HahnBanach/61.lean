import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 62. StrongDual separates closed convex cone and point
lemma exists_dual_vector_separating_cone {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (K : Set E) (hcone : ConvexCone 𝕜 K) (hclosed : IsClosed K)
    {x : E} (hx : x ∉ K) :
    ∃ f : StrongDual 𝕜 E, ∀ y ∈ K, re (f y) ≤ re (f x) := by
  sorry
