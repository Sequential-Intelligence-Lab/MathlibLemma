import Mathlib

lemma spectrum.eq_of_eq_pow
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a b : A) (n : ℕ) (hn : 0 < n) (h : a ^ n = b ^ n) :
    spectrum R a = spectrum R b := by
  sorry
