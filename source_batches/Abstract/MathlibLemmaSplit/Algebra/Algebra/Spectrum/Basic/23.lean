import Mathlib

lemma spectrum.subset_preimage_map_polynomial
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (a : A) (p : Polynomial R) :
    spectrum R (Polynomial.aeval a p) ⊆ {r : R | ∃ s ∈ spectrum R a, p.Eval s = r} := by
  sorry
