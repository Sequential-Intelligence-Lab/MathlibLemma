import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma evariance_equiv_of_support_eq
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : MeasureTheory.Measure Ω}
    (h : μ = ν) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X μ = ProbabilityTheory.evariance X ν := by
  -- Simplify the expression using the given equality of measures
  simp [h, ProbabilityTheory.evariance]
  -- Since μ = ν, the expected values and variances are the same
  <;> simp [h, ProbabilityTheory.evariance]
  <;> simp [h, ProbabilityTheory.evariance]