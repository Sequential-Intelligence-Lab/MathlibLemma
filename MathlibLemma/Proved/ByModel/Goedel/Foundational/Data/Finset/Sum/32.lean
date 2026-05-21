import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma toLeft_eq_empty_iff {α β} {u : Finset (α ⊕ β)} :
    u.toLeft = (∅ : Finset α) ↔ ∀ a, Sum.inl a ∉ u := by
  have h_forward : u.toLeft = (∅ : Finset α) → ∀ a, Sum.inl a ∉ u := by
    intro h
    intro a
    have h₁ : a ∉ u.toLeft := by
      rw [h]
      simp
    have h₂ : a ∈ u.toLeft ↔ Sum.inl a ∈ u := by
      apply Finset.mem_toLeft
    have h₃ : ¬(a ∈ u.toLeft) := h₁
    have h₄ : ¬(Sum.inl a ∈ u) := by
      intro h₅
      have h₆ : a ∈ u.toLeft := by
        rw [Finset.mem_toLeft]
        exact h₅
      contradiction
    exact h₄
  
  have h_backward : (∀ a, Sum.inl a ∉ u) → u.toLeft = (∅ : Finset α) := by
    intro h
    apply Finset.eq_empty_of_forall_not_mem
    intro a ha
    have h₁ : a ∈ u.toLeft := ha
    have h₂ : a ∈ u.toLeft ↔ Sum.inl a ∈ u := by
      apply Finset.mem_toLeft
    have h₃ : Sum.inl a ∈ u := by
      rw [h₂] at h₁
      exact h₁
    have h₄ : Sum.inl a ∉ u := h a
    exact h₄ h₃
  
  exact ⟨h_forward, h_backward⟩