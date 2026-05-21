import Mathlib

-- 41. A lemma linking Bernstein approximation and integration
lemma integral_bernsteinApproximation
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    (f : C(I, E)) :
    Tendsto (fun n => ∫ x, bernsteinApproximation n f x ∂(Measure.restrict Measure.lebesgue Set.Icc01))
      atTop
      (𝓝 (∫ x, f x ∂(Measure.restrict Measure.lebesgue Set.Icc01))) := by
  sorry
