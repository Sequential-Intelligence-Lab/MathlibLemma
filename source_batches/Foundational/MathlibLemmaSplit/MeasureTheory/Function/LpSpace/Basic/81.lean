import Mathlib

lemma Lp.eLpNorm_star_eq {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedAddCommGroup R]
    [StarAddMonoid R] [NormedStarGroup R]
    (f : MeasureTheory.Lp R p μ) :
    MeasureTheory.eLpNorm (MeasureTheory.Lp.star f) p μ =
      MeasureTheory.eLpNorm f p μ := by
  sorry
