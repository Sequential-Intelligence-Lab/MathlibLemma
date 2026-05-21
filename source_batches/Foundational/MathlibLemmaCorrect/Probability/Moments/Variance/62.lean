import Mathlib

lemma variance_add_covariance [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X Y : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.variance (X + Y) μ =
      ProbabilityTheory.variance X μ + ProbabilityTheory.variance Y μ +
        2 * ProbabilityTheory.cov X Y μ := by
  sorry
