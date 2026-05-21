import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set
lemma Graph.Inc.other_inc {G : Graph α β}
    (h : G.Inc e x) : G.Inc e h.other := by 
  sorry