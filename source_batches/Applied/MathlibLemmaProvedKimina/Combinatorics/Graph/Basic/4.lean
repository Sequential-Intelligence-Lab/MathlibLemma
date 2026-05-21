import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set
lemma Graph.IsLoopAt_iff_isLink_eq {G : Graph α β} :
    G.IsLoopAt e x ↔ G.IsLink e x x := by
  sorry