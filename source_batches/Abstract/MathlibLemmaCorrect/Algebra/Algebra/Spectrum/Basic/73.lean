import Mathlib

lemma spectrum.map_star_eq_conj
    {R A : Type*} [IsROrC R] [StarRing A] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R (star a) = IsROrC.conj '' spectrum R a := by
  sorry
