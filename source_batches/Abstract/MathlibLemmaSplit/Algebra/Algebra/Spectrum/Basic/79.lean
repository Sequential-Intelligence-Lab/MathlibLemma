import Mathlib

lemma spectrum.infinite_of_resolventSet_properSubset
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A] [Infinite R]
    (a : A) (hsub : resolventSet R a ⊂ Set.univ) :
    (spectrum R a).Infinite := by
  sorry
