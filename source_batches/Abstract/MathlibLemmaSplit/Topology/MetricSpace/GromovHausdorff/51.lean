import Mathlib

/-- In `GHSpace`, closed balls are compact. -/
lemma GromovHausdorff.isCompact_closedBall
    (p : GromovHausdorff.GHSpace) (r : ℝ) :
    IsCompact (Metric.closedBall p r) := by
  sorry
