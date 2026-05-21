import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma toLeft_image_inr {α β} [DecidableEq (α ⊕ β)] (t : Finset β) :
    (t.image Sum.inr : Finset (α ⊕ β)).toLeft = ∅ := by
  have h_main : ∀ (a : α), Sum.inl a ∉ (t.image Sum.inr : Finset (α ⊕ β)) := by
    intro a h
    -- Assume for contradiction that Sum.inl a is in the image of t under Sum.inr
    have h₁ : Sum.inl a ∈ (t.image Sum.inr : Finset (α ⊕ β)) := h
    -- By definition of image, there exists some b in t such that Sum.inr b = Sum.inl a
    have h₂ : ∃ (b : β), b ∈ t ∧ Sum.inr b = Sum.inl a := by
      simpa [Finset.mem_image] using h₁
    -- Obtain such a b
    obtain ⟨b, hb, h₃⟩ := h₂
    -- But Sum.inr b cannot equal Sum.inl a because they are different constructors
    have h₄ : Sum.inr b ≠ Sum.inl a := by
      intro h₄
      -- If they were equal, we could extract a contradiction by pattern matching
      cases h₄
    -- Contradiction arises as Sum.inr b cannot equal Sum.inl a
    exact h₄ h₃
  
  have h_final : (t.image Sum.inr : Finset (α ⊕ β)).toLeft = ∅ := by
    apply Finset.eq_empty_of_forall_not_mem
    intro a ha
    -- If there were an element in the toLeft set, it would mean Sum.inl a is in the image, which contradicts h_main
    have h₁ : Sum.inl a ∈ (t.image Sum.inr : Finset (α ⊕ β)) := by
      simpa [Finset.mem_toLeft] using ha
    -- Using h_main, we get a contradiction
    have h₂ : Sum.inl a ∉ (t.image Sum.inr : Finset (α ⊕ β)) := h_main a
    exact h₂ h₁
  
  apply h_final
