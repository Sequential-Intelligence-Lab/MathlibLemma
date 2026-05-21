import Mathlib

lemma evariance_add_le_two_mul [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {X Y : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) (hY : ProbabilityTheory.MemLp Y 2 μ) :
    ProbabilityTheory.evariance (X + Y) μ ≤
      2 * (ProbabilityTheory.evariance X μ + ProbabilityTheory.evariance Y μ) := by
  sorry
