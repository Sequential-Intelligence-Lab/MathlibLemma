import Mathlib

lemma sumEquiv_apply_toRight {α β} (u : Finset (α ⊕ β)) :
    (Finset.sumEquiv (α := α) (β := β) u).2 = u.toRight := by
  sorry
