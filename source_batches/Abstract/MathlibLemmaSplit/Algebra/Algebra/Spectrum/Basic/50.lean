import Mathlib

lemma spectrum.nonempty_of_not_isUnit
    {R A : Type*} [CommRing R] [Nontrivial R] [Ring A] [Algebra R A]
    (a : A) (h : ¬ IsUnit a) :
    (spectrum R a).Nonempty := by
  sorry
