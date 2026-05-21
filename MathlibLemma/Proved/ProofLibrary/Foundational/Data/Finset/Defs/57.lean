import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.ssubset_of_injective_image {α β} [DecidableEq α] [DecidableEq β]
    {f : α → β} (hf : Function.Injective f)
    {s t : Finset α} (h : s.image f ⊂ t.image f) : s ⊂ t := by
  have h_subset : s ⊆ t := by
    intro a ha
    have h₁ : f a ∈ s.image f := Finset.mem_image_of_mem f ha
    have h₂ : s.image f ⊆ t.image f := h.1
    have h₃ : f a ∈ t.image f := h₂ h₁
    obtain ⟨b, hb, h₄⟩ := Finset.mem_image.mp h₃
    have h₅ : a = b := by
      apply hf
      simp_all
    rw [h₅]
    exact hb
  
  have h_ne : s ≠ t := by
    intro h_eq
    have h₁ : s.image f = t.image f := by
      rw [h_eq]
    have h₂ : s.image f ⊂ t.image f := h
    have h₃ : s.image f ⊆ t.image f := h₂.1
    have h₄ : ¬(s.image f = t.image f) := by
      intro h₅
      have h₆ : t.image f ⊆ s.image f := by
        rw [h₅]
      have h₇ : s.image f ⊂ t.image f := h₂
      exact h₇.2 (by
        simp_all [Finset.Subset.trans]
        <;> aesop)
    exact h₄ (by simp_all)
  
  have h_main : s ⊂ t := by
    refine' Finset.ssubset_iff_subset_ne.mpr ⟨h_subset, h_ne⟩
  
  exact h_main
