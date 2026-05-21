import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem lemma_1 (M G H R α β γ δ : Type*) [Group G] [MulAction G α] {a b : α} :
    a ∈ MulAction.orbit G b ↔ ∃ g : G, g • b = a := by
  simp only [MulAction.orbit, Set.mem_range]
  all_goals
    try { aesop }