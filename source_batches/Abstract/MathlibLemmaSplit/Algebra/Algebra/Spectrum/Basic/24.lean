import Mathlib

lemma spectrum.map_polynomial_subset_image_eval
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) (p : Polynomial R) :
    spectrum R (Polynomial.aeval a p) ⊆ p.eval '' spectrum R a := by
  sorry
