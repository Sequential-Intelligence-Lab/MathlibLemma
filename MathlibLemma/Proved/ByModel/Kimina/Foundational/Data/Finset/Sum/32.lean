import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem toLeft_eq_empty_iff {α β} {u : Finset (α ⊕ β)} :
    u.toLeft = (∅ : Finset α) ↔ ∀ a, Sum.inl a ∉ u := by
  apply Iff.intro
  · -- Forward direction: if u.toLeft = ∅, then ∀ a, Sum.inl a ∉ u
    intro h
    intro a
    by_contra h2
    have h3 : a ∈ u.toLeft := by
      simp [Finset.mem_toLeft] at *
      all_goals try tauto
    have h4 : a ∉ u.toLeft := by
      rw [h]
      simp
    contradiction
  · -- Backward direction: if ∀ a, Sum.inl a ∉ u, then u.toLeft = ∅
    intro h
    have h2 : u.toLeft = ∅ := by
      ext x
      simp
      intro h5
      have h6 : Sum.inl x ∈ u := by
        have hx : x ∈ u.toLeft := by
          tauto
        simp [Finset.mem_toLeft] at hx ⊢
        all_goals try tauto
      have h7 : Sum.inl x ∉ u := h x
      contradiction
    exact h2