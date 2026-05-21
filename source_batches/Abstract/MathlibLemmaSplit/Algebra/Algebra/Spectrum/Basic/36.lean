import Mathlib

lemma spectrum.ssubset_univ_of_not_isUnit
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (h : ¬ IsUnit a) :
    spectrum R a ⊂ (Set.univ : Set R) := by
  sorry
