import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fintype.card_eq_card_univ (α : Type*) [Fintype α] :
    Fintype.card α = (Finset.univ : Finset α).card := by
  have h : (Finset.univ : Finset α).card = Fintype.card α := by
    apply Finset.card_univ
  
  have h_main : Fintype.card α = (Finset.univ : Finset α).card := by
    rw [h]
    <;>
    rfl
  
  apply h_main