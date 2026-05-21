import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.equivCauchy_symm_apply (x : CauSeq.Completion.Cauchy (abs : ℚ → ℚ)) :
    Real.equivCauchy.symm x = Real.ofCauchy x := by
  have h : Real.equivCauchy.symm = Real.ofCauchy := by
    rfl
  rw [h]
  <;> simp_all
  <;> aesop
