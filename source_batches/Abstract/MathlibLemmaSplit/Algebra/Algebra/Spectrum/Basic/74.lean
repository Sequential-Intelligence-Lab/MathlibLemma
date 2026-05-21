import Mathlib

lemma spectrum.real_subset_of_starSemiring
    {R A : Type*} [IsROrC R] [StarRing A] [Ring A] [Algebra R A]
    (a : A) (h : IsSelfAdjoint a) :
    spectrum R a ⊆ {z : R | IsROrC.im z = 0} := by
  sorry
