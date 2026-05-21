import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma mgf_dirac_point
    {Ω : Type*} [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {ω : Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X (MeasureTheory.Measure.dirac ω) t =
      Real.exp (t * X ω) := by
  have h_main : ProbabilityTheory.mgf X (MeasureTheory.Measure.dirac ω) t = Real.exp (t * X ω) := by
    -- Use the definition of the moment generating function
    rw [ProbabilityTheory.mgf]
    -- Use the property of the Dirac measure to simplify the integral
    -- The integral of a function against the Dirac measure at ω is the function evaluated at ω
    -- This holds for any function, regardless of measurability
    rw [MeasureTheory.integral_dirac]
    <;>
    simp_all [Real.exp_ne_zero]
    <;>
    norm_num
    <;>
    ring_nf
    <;>
    simp_all [Real.exp_ne_zero]
    <;>
    norm_num
    <;>
    linarith
  
  apply h_main
