import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Filter.ker_eq_ker {α} {f g : Filter α} (h : f = g) :
    f.ker = g.ker := by
  -- Since f = g, the collections of sets in f and g are identical.
  -- Therefore, the intersection of all sets in f is the same as the intersection of all sets in g.
  rw [h]
  -- This line uses the fact that f = g to rewrite f.ker as g.ker, completing the proof.
  <;> rfl