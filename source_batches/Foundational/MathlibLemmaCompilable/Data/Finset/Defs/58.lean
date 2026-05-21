import Mathlib

lemma Finset.eq_of_subset_of_injOn {α} {s t : Finset α} {f : α → α}
    (hsub : s ⊆ t) (hsub' : t ⊆ s) (hinj : Set.InjOn f (s : Set α)) :
    s = t := by
  sorry
