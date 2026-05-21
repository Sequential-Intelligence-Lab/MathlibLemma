import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.card_univ_product {α β : Type*} [Fintype α] [Fintype β] :
    (Finset.univ : Finset (α × β)).card =
      (Finset.univ : Finset α).card * (Finset.univ : Finset β).card := by
  have h : (Finset.univ : Finset (α × β)) = Finset.product (Finset.univ : Finset α) (Finset.univ : Finset β) := by
    ext ⟨a, b⟩
    simp [Finset.mem_product, Finset.mem_univ]
  rw [h]
  exact Finset.card_product (Finset.univ : Finset α) (Finset.univ : Finset β)