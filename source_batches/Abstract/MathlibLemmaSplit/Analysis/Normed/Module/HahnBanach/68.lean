import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 69. Weak-* compactness of closed balls in StrongDual (Banach–Alaoglu style)
lemma StrongDual.ball_weakStar_compact {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (r : ℝ) :
    IsCompact {f : StrongDual 𝕜 E | ‖f‖ ≤ r} := by
  sorry
