import Mathlib

lemma spectrum.subset_closure_eval₂_polynomialRoots
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ⊆ { r : R | ∃ p : Polynomial R, Polynomial.aeval a p = 0 ∧ p.Eval r = 0 } := by
  sorry
