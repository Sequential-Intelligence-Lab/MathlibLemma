import Mathlib

lemma disjSum_product_left {α β γ} (s : Finset α) (t : Finset β) (u : Finset γ) :
    (s.product u).disjSum t =
      (s.disjSum t).product u := by
  sorry
