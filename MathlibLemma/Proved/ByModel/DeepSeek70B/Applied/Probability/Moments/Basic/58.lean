import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma mgf_dirac_point
    {Ω : Type*} [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {ω : Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X (MeasureTheory.Measure.dirac ω) t =
      Real.exp (t * X ω) := by
  -- Simplify the expression using the definition of the moment generating function and properties of the Dirac measure.
  simp [ProbabilityTheory.mgf, MeasureTheory.integral_dirac]
  -- The integral of e^(t * X) with respect to the Dirac measure at ω is just e^(t * X(ω)).
  <;> rfl