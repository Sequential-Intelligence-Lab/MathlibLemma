import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_singleton_right {α β} [DecidableEq (α ⊕ β)]
    (s : Finset α) (b : β) :
    s.disjSum ({b} : Finset β) =
      insert (Sum.inr b) (s.image Sum.inl) := by
  have h₁ : s.disjSum ({b} : Finset β) = s.image (Sum.inl : α → α ⊕ β) ∪ ({b} : Finset β).image (Sum.inr : β → α ⊕ β) := by
    simp [Finset.disjSum]
    <;>
    aesop
  
  have h₂ : ({b} : Finset β).image (Sum.inr : β → α ⊕ β) = {Sum.inr b} := by
    simp [Finset.image_singleton]
    <;>
    aesop
  
  have h₃ : s.disjSum ({b} : Finset β) = s.image (Sum.inl : α → α ⊕ β) ∪ {Sum.inr b} := by
    rw [h₁, h₂]
    <;>
    aesop
  
  have h₄ : s.image (Sum.inl : α → α ⊕ β) ∪ {Sum.inr b} = {Sum.inr b} ∪ s.image (Sum.inl : α → α ⊕ β) := by
    apply Finset.ext
    intro x
    simp [Finset.mem_union]
    <;>
    tauto
  
  have h₅ : s.disjSum ({b} : Finset β) = {Sum.inr b} ∪ s.image (Sum.inl : α → α ⊕ β) := by
    rw [h₃]
    rw [h₄]
    <;>
    aesop
  
  have h₆ : insert (Sum.inr b) (s.image Sum.inl) = {Sum.inr b} ∪ s.image (Sum.inl : α → α ⊕ β) := by
    simp [Finset.ext_iff, Finset.mem_union, Finset.mem_insert, Finset.mem_image]
    <;>
    aesop
  
  have h₇ : s.disjSum ({b} : Finset β) = insert (Sum.inr b) (s.image Sum.inl) := by
    rw [h₅]
    rw [h₆]
    <;>
    aesop
  
  apply h₇
