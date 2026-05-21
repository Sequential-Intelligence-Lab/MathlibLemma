import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.mk_neg_mk (f : CauSeq ℚ abs) :
    -Real.mk f = Real.mk (-f) := by
  have h_main : Real.mk (-f) = -Real.mk f := by
    apply Real.mk_neg
  
  have h_final : -Real.mk f = Real.mk (-f) := by
    rw [h_main]
    <;> simp_all [neg_neg]
    <;> linarith
  
  exact h_final
