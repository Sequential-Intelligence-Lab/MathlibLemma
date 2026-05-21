import Mathlib

lemma spectrum.subset_of_pow_eq_zero
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (n : ℕ) (hn : 0 < n) (h : a ^ n = 0) :
    spectrum R a ⊆ {0} := by
  sorry
