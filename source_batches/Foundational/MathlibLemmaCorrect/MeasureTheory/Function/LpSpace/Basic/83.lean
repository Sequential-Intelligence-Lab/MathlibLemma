import Mathlib

lemma Lp.star_isometry {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup R]
    [StarAddMonoid R] [NormedStarGroup R] :
    Isometry (MeasureTheory.Lp.star : MeasureTheory.Lp R p μ → MeasureTheory.Lp R p μ) := by
  sorry
