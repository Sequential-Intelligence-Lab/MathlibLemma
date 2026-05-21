import Mathlib

lemma Finset.univ_product_univ {α β : Type*} [Fintype α] [Fintype β] :
    (Finset.univ : Finset (α × β)) =
      (Finset.univ : Finset α).product (Finset.univ : Finset β) := by
  sorry
