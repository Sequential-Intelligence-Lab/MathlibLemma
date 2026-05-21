import Mathlib

lemma sumEquiv_image_swap {α β} (u : Finset (α ⊕ β)) :
    Finset.sumEquiv (α := α) (β := β) (u.image Sum.swap) =
      Prod.swap (Finset.sumEquiv (α := β) (β := α) u) := by
  sorry
