import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set
theorem Graph.loopSet_eq_empty_of_no_loops {G : Graph α β} (x : α)
    (h : ∀ e, ¬ G.IsLoopAt e x) :
    G.loopSet x = (∅ : Set β) := by
  ext e
  simp [Set.mem_setOf_eq, h]
