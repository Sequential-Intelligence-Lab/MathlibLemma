import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Filter.ker_eq_ker {α} {f g : Filter α} (h : f = g) :
    f.ker = g.ker := by
  have h_main : f.ker = g.ker := by
    rw [h]
    <;>
    simp_all
    <;>
    try aesop
  
  exact h_main
