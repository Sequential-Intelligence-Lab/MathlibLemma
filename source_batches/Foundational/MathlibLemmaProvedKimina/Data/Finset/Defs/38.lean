import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.ssubset_of_ssubset_coe {α} {s t : Finset α}
    (h : (s : Set α) ⊂ (t : Set α)) : s ⊂ t := by
  have h1 : s ⊆ t := by
    intro x hx
    have h3 : x ∈ (s : Set α) := by
      simp [Finset.mem_coe, hx]
    have h4 : (s : Set α) ⊆ (t : Set α) := h.1
    have h5 : x ∈ (t : Set α) := h4 h3
    have h6 : x ∈ t := by
      simp [Finset.mem_coe] at h5 ⊢
      all_goals try { tauto }
    exact h6
  have h7 : ¬t ⊆ s := by
    intro h8
    have h9 : (t : Set α) ⊆ (s : Set α) := by
      intro y hy
      have h10 : y ∈ t := by
        simp [Finset.mem_coe] at hy ⊢
        all_goals try { tauto }
      have h11 : y ∈ s := h8 h10
      have h12 : y ∈ (s : Set α) := by
        simp [Finset.mem_coe, h11]
      exact h12
    have h13 : ¬(t : Set α) ⊆ (s : Set α) := h.2
    contradiction
  exact ⟨h1, h7⟩