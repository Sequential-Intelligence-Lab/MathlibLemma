import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 73. StrongDual of Lp is isometric to dual Lq (placeholder)
lemma StrongDual.Lp_dual {𝕜 : Type*} [IsROrC 𝕜]
    {α : Type*} [MeasurableSpace α]
    {p : ℝ} (hp : 1 < p) (hp' : p < ∞) :
    ∃ (q : ℝ), True := by
  sorry
