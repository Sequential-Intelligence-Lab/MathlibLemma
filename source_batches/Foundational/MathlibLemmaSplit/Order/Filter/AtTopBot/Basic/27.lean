import Mathlib

lemma Filter.atTop_prod_atTop_eq {α β}
    [Preorder α] [IsDirected α (· ≤ ·)]
    [Preorder β] [IsDirected β (· ≤ ·)] :
    (Filter.atTop : Filter (α × β)) =
      Filter.comap Prod.fst Filter.atTop ⊓
      Filter.comap Prod.snd Filter.atTop := by
  sorry
