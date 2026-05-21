import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.card_univ_product {α β : Type*} [Fintype α] [Fintype β] :
    (Finset.univ : Finset (α × β)).card =
      (Finset.univ : Finset α).card * (Finset.univ : Finset β).card := by
  have h_univ_prod : (Finset.univ : Finset (α × β)) = (Finset.univ : Finset α) ×ˢ (Finset.univ : Finset β) := by
    rw [Finset.ext_iff]
    intro ⟨a, b⟩
    simp [Finset.mem_product]
    <;>
    aesop
  
  have h_card_prod : ((Finset.univ : Finset α) ×ˢ (Finset.univ : Finset β)).card = (Finset.univ : Finset α).card * (Finset.univ : Finset β).card := by
    rw [Finset.card_product]
    <;>
    simp
  
  have h_main : (Finset.univ : Finset (α × β)).card = (Finset.univ : Finset α).card * (Finset.univ : Finset β).card := by
    rw [h_univ_prod]
    rw [h_card_prod]
  
  apply h_main