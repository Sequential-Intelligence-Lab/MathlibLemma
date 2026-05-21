import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

/-! ### Brainstormed lemmas about `moment` -/
lemma cgf_eq_log_mgf
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : MeasureTheory.Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.cgf X μ t =
      Real.log (ProbabilityTheory.mgf X μ t) := by 
  simp only [ProbabilityTheory.cgf, ProbabilityTheory.mgf]
  all_goals try { 
    try { 
      norm_num [Real.log_exp]
    }
  }