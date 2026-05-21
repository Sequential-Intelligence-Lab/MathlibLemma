import Mathlib

lemma spectrum.ssubset_univ_of_nontrivial
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A] [Nontrivial A]
    (a : A) :
    spectrum R a ⊂ (Set.univ : Set R) := by
  sorry
