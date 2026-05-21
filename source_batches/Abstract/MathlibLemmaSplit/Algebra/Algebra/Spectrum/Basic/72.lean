import Mathlib

lemma spectrum.eq_of_mul_right_cancel
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (u : Aˣ) (a : A) :
    spectrum R (a * u) = spectrum R a := by
  sorry
