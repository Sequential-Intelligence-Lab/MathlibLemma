import Mathlib

lemma spectrum.mul_eq_zero_subset
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a b : A) :
    spectrum R (a * b) ⊆ spectrum R a ∪ spectrum R b := by
  sorry
