import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem toLeft_image_inr {α β} [DecidableEq (α ⊕ β)] (t : Finset β) :
    (t.image Sum.inr : Finset (α ⊕ β)).toLeft = ∅ := by
  ext a
  simp [Finset.mem_toLeft, Finset.mem_image]
  all_goals
  try { 
    aesop
  }
  all_goals
  try { 
    intro h
    rcases h with ⟨b, hb, heq⟩
    have h1 : Sum.inr b ≠ Sum.inl a := by
      simp [Sum.inr_ne_inl]
    exfalso
    exact h1 heq
  }