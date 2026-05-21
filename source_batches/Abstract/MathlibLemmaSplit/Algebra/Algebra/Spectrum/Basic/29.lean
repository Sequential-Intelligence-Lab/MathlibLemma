import Mathlib

lemma spectrum.subset_sUnion_polynomialRoots
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ⊆ ⋃ p : Polynomial R, {r : R | Polynomial.aeval a p = 0 ∧ p.Eval r = 0} := by
  sorry
