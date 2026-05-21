import Mathlib

lemma spectrum.subset_image_of_resolventSet_injective
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A)
    (h : Set.InjOn (spectrum.resolvent a) (resolventSet R a)) :
    spectrum R a ⊆ (fun r => r) '' spectrum R a := by
  sorry
