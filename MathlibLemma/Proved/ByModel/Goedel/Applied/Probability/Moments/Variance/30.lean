import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma evariance_equiv_of_support_eq
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : MeasureTheory.Measure Ω}
    (h : μ = ν) (X : Ω → ℝ) :
    ProbabilityTheory.evariance X μ = ProbabilityTheory.evariance X ν := by
  have h₁ : ProbabilityTheory.evariance X μ = ProbabilityTheory.evariance X ν := by
    rw [h]
    <;>
    simp_all [ProbabilityTheory.evariance]
    <;>
    simp_all [MeasureTheory.integral_congr_ae]
    <;>
    congr 1 <;>
    ext1 x <;>
    simp_all [sub_eq_add_neg]
    <;>
    ring_nf
    <;>
    simp_all
    <;>
    linarith
  
  exact h₁