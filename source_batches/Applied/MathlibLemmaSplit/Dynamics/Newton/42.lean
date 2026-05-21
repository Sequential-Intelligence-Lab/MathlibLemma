import Mathlib

/-- If two polynomials have identical Newton maps on all algebras over a field, then they differ
by a constant polynomial. -/
lemma Polynomial.eq_add_C_of_newtonMap_eq_everywhere
    {K : Type*} [Field K] (P Q : K[X])
    (hPQ : ∀ (L : Type*) [Field L] [Algebra K L] (x : L),
      P.newtonMap x = Q.newtonMap x) :
    ∃ c : K, P = Q + Polynomial.C c := by
  sorry
