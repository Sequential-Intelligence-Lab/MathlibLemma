import Mathlib

/-- Under separability, the Newton map has no stationary points away from the roots. -/
lemma Polynomial.newtonMap_ne_fixed_of_not_root
    {R S : Type*} [Field R] [Field S] [Algebra R S]
    {P : R[X]} {x : S}
    (hsep : P.Separable)
    (hx : aeval x P ≠ 0) :
    P.newtonMap x ≠ x := by
  sorry
