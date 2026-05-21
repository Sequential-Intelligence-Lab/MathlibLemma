import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 90. Approximation of identity by finite rank operators via duals (placeholder)
lemma exists_finiteRank_approx_id_strongDual {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] :
    ∃ (T : ℕ → E →L[𝕜] E),
      (∀ n, FiniteDimensional 𝕜 (LinearMap.range T n)) ∧
      Tendsto (fun n => T n) atTop (nhds (ContinuousLinearMap.id 𝕜 E)) := by
  sorry
