import Mathlib

/-- If a polynomial over a field has a root with multiplicity `m`, then the Newton map has
a superattracting fixed point of order `m`. -/
lemma Polynomial.order_of_fixedPoint_newtonMap_eq_root_multiplicity
    {K : Type*} [Field K] (P : K[X]) {r : K}
    (hr : aeval r P = 0) :
    ∃ m, 0 < m ∧
      (Polynomial.multiplicity r P).get m ∧
      ∀ᶠ x in Filter.nhds r,
        ‖P.newtonMap x - r‖ ≤ ‖x - r‖^(m+1) := by
  sorry
