import Mathlib

lemma spectrum.subset_of_commSemiring_hom
    {R S A : Type*} [CommSemiring R] [CommSemiring S]
    [Ring A] [Algebra R A] [Algebra S A]
    (f : R →+* S)
    [Algebra R S] [IsScalarTower R S A]
    (a : A) :
    spectrum S a ⊆ f '' spectrum R a := by
  sorry
