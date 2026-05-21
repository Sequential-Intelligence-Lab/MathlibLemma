import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 64. Dual vector controlling distance to closed convex set
lemma exists_dual_vector_control_dist_convex {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (C : Set E) (hC : IsClosed C) (hconv : Convex 𝕜 C) (x : E) :
    ∃ f : StrongDual 𝕜 E, ‖f‖ = 1 ∧
      dist x C = supᵢ (fun y : C => re (f x - f y)) := by
  sorry
