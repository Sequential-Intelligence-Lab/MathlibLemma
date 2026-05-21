import Mathlib

open scoped BigOperators
open MeasureTheory

lemma Lp.star_involutive'
    {α R : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} (μ : Measure α)
    [NormedAddCommGroup R] [StarAddMonoid R] [NormedStarGroup R] :
    Function.Involutive
      (MeasureTheory.Lp.star :
        MeasureTheory.Lp R p μ → MeasureTheory.Lp R p μ) := by
  sorry