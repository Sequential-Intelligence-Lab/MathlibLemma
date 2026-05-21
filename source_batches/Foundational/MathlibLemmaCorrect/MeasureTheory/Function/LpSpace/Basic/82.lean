import Mathlib

lemma Lp.norm_star {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup R]
    [StarAddMonoid R] [NormedStarGroup R]
    (f : MeasureTheory.Lp R p μ) :
    ‖MeasureTheory.Lp.star f‖ = ‖f‖ := by
  sorry
