import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.ringEquivCauchy_symm_apply
    (x : CauSeq.Completion.Cauchy (abs : ℚ → ℚ)) :
    Real.ringEquivCauchy.symm x = Real.ofCauchy x := by
  have h_main : Real.ringEquivCauchy.symm = Real.ofCauchy := by
    funext x
    rfl
  
  have h_final : Real.ringEquivCauchy.symm x = Real.ofCauchy x := by
    rw [h_main]
    <;>
    simp_all
    <;>
    rfl
  
  exact h_final
