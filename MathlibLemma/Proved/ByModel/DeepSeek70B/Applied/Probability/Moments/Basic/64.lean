import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma cgf_eq_log_mgf
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : MeasureTheory.Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.cgf X μ t =
      Real.log (ProbabilityTheory.mgf X μ t) := by
  -- By definition, the cumulant generating function (cgf) is the logarithm of the moment generating function (mgf).
  rw [ProbabilityTheory.cgf, ProbabilityTheory.mgf]
  -- Simplifying the expression, we directly obtain the desired equality.
  <;> simp
  <;> rfl