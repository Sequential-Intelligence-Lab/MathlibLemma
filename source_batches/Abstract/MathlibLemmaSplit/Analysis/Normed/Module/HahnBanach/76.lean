import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 77. Norm of evaluation functional from StrongDual to 𝕜 equals norm of point
lemma StrongDual.eval_norm {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] (x : E) :
    ‖(fun f : StrongDual 𝕜 E => f x)‖ = ‖x‖ := by
  sorry
