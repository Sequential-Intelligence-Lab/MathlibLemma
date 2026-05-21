import Mathlib

lemma spectrum.subset_singleton_of_isUnit_sub_eq_zero
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (r : R) (h : IsUnit (algebraMap R A r - a)) :
    spectrum R a ⊆ {r} := by
  sorry
