import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma IsPowMul.one {R : Type*} [Monoid R] :
    IsPowMul (fun _ : R => (1 : ℝ)) := by 
  unfold IsPowMul
  all_goals
    try { 
      intros x y
      all_goals simp
    }
  all_goals
    try { 
      intros x n
      all_goals simp
    }
  all_goals
    try { 
      all_goals simp
    }
