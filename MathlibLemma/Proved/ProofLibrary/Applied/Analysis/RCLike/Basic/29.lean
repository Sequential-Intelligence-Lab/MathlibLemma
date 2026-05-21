import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma RCLike.normSq_real (x : ℝ) :
    RCLike.normSq (x : ℝ) = x * x := by
  simp [RCLike.normSq_apply, RCLike.re, RCLike.im]
  all_goals
    try ring
