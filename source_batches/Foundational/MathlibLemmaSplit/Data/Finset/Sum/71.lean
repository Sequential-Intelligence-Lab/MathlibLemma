import Mathlib

lemma disjSum_product_right {α β γ} (s : Finset α) (t : Finset β) (u : Finset γ) :
    s.disjSum (t.product u) =
      (s.disjSum t).product u := by
  sorry
