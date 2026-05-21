import Mathlib

/-- Over a field of characteristic zero, the Newton map for a polynomial with nonzero constant
term has no fixed point at zero. -/
lemma Polynomial.newtonMap_zero_ne_zero_of_const_ne_zero
    {K : Type*} [Field K] [CharZero K]
    (P : K[X]) (hconst : P.coeff 0 ≠ 0) :
    P.newtonMap (0 : K) ≠ 0 := by
  sorry
