import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.log_le_log_of_nonneg {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxy : x ≤ y) (hx₀ : x ≠ 0) (hy₀ : y ≠ 0) :
    Real.log x ≤ Real.log y := by
  have hx_pos : x > 0 := by
    by_contra h
    push_neg at h
    have h1 : x = 0 := by
      linarith
    tauto
  have hy_pos : y > 0 := by
    by_contra h
    push_neg at h
    have h1 : y = 0 := by
      linarith
    tauto
  apply Real.log_le_log
  all_goals try linarith