import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 79. StrongDual norm is support function of unit ball
lemma StrongDual.norm_as_sup_on_unit_ball {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] (f : StrongDual 𝕜 E) :
    ‖f‖ = ⨆ x : {x : E // ‖x‖ ≤ 1}, ‖f x‖ := by
  sorry
