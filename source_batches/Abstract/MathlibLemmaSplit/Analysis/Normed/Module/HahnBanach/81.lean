import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 82. StrongDual strictly convex implies uniqueness of best approximation
lemma StrongDual.best_approximation_unique {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [StrictConvexSpace 𝕜 (StrongDual 𝕜 E)]
    (C : Set (StrongDual 𝕜 E)) (hC : Convex 𝕜 C) (hCnonempty : C.Nonempty)
    (x : StrongDual 𝕜 E) :
    ∃! y ∈ C, dist x y = infᵀ (Set.image (fun z => dist x z) C) := by
  sorry
