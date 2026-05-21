import Mathlib

lemma resolventSet.nonempty_of_isUnit
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (h : IsUnit a) :
    (resolventSet R a).Nonempty := by
  sorry
