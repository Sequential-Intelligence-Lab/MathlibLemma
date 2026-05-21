import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.card_univ_sum {α β : Type*} [Fintype α] [Fintype β] :
    (Finset.univ : Finset (α ⊕ β)).card =
      (Finset.univ : Finset α).card + (Finset.univ : Finset β).card := by
  have h₁ : Fintype.card (α ⊕ β) = Fintype.card α + Fintype.card β := by
    rw [Fintype.card_sum]
    <;>
    simp [add_comm]
  
  have h₂ : (Finset.univ : Finset (α ⊕ β)).card = Fintype.card (α ⊕ β) := by
    rw [Finset.card_univ]
    <;>
    simp [Fintype.card_finset]
  
  have h₃ : (Finset.univ : Finset α).card = Fintype.card α := by
    rw [Finset.card_univ]
    <;>
    simp [Fintype.card_finset]
  
  have h₄ : (Finset.univ : Finset β).card = Fintype.card β := by
    rw [Finset.card_univ]
    <;>
    simp [Fintype.card_finset]
  
  have h₅ : (Finset.univ : Finset (α ⊕ β)).card = (Finset.univ : Finset α).card + (Finset.univ : Finset β).card := by
    rw [h₂, h₁]
    <;>
    (try simp_all) <;>
    (try ring_nf) <;>
    (try norm_num) <;>
    (try linarith) <;>
    (try nlinarith)
    <;>
    (try
      {
        simp_all [Finset.card_univ, Fintype.card_finset]
        <;>
        ring_nf
        <;>
        norm_num
        <;>
        linarith
      })
    <;>
    (try
      {
        simp_all [Finset.card_univ, Fintype.card_finset]
        <;>
        ring_nf
        <;>
        norm_num
        <;>
        linarith
      })
  
  apply h₅