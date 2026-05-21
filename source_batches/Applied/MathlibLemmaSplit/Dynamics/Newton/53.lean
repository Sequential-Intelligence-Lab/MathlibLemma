import Mathlib

/-- The Newton map for a polynomial with symmetric coefficients is equivariant under negation. -/
lemma Polynomial.newtonMap_neg_equiv
    {K : Type*} [Field K] [CharZero K]
    (P : K[X])
    (hsymm : ∀ i, P.coeff i = P.coeff (P.natDegree - i)) :
    ∀ x, P.newtonMap (-x) = - P.newtonMap x := by
  sorry
