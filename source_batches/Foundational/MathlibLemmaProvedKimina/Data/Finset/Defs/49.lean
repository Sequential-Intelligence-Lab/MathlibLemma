import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.forall_mem_subtype_iff {α} (s : Finset α) (p : {a // a ∈ s} → Prop) :
    (∀ x : {a // a ∈ s}, p x) ↔ ∀ a (h : a ∈ s), p ⟨a, h⟩ := by 
  constructor
  · -- Forward direction
    intro h
    intro a ha
    exact h ⟨a, ha⟩
  · -- Backward direction
    intro h
    intro x
    rcases x with ⟨a, ha⟩
    exact h a ha