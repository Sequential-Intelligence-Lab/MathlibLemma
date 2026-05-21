import Mathlib

lemma resolventSet.infinite_of_spectrum_properSubset
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (hsub : spectrum R a ⊂ Set.univ) :
    (resolventSet R a).Infinite := by
  sorry
