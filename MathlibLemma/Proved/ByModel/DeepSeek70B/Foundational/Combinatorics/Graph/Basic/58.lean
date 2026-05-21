import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.loopSet_eq_empty_of_no_loops {G : Graph α β} (x : α)
    (h : ∀ e, ¬ G.IsLoopAt e x) :
    G.loopSet x = (∅ : Set β) := by
  ext e
  constructor <;> simp_all [Set.mem_empty_iff_false]
  <;> aesop