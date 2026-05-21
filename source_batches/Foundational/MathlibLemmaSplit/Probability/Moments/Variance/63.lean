import Mathlib

lemma evariance_add_covariance [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X Y : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.evariance (X + Y) μ =
      ProbabilityTheory.evariance X μ +
        ProbabilityTheory.evariance Y μ +
        2 • ENNReal.ofReal (ProbabilityTheory.cov X Y μ) := by
  sorry
