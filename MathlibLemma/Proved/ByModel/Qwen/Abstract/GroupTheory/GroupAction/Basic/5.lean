import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_eq_univ_iff [Group G] [MulAction G α] :
    MulAction.fixedPoints G α = Set.univ ↔
      ∀ g : G, ∀ a : α, g • a = a := by
  constructor
  . intro h g a
    have : a ∈ MulAction.fixedPoints G α := by
      rw [h]
      exact Set.mem_univ a
    exact this g
  . intro h
    ext a
    constructor
    . intro _
      exact Set.mem_univ a
    . intro _
      intro g
      exact h g a