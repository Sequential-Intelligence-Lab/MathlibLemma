import Mathlib

/-- Newton iteration for a polynomial with coefficients in a valuation ring stays inside the
valuation ring as long as the initial point does. -/
lemma Polynomial.newtonMap_mem_valuationSubring
    {K : Type*} [Field K] [hv : Valued K ℤₘ₀]
    (P : (hv.v.valuationSubring : Subring K)[X])
    {x : hv.v.valuationSubring} :
    P.newtonMap x ∈ hv.v.valuationSubring := by
  sorry
