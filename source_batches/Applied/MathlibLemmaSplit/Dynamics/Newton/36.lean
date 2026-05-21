import Mathlib

/-- The Newton map for the minimal polynomial of an algebraic element over a field fixes that
element. -/
lemma Polynomial.isFixedPt_newtonMap_minpoly
    {K L : Type*} [Field K] [Field L] [Algebra K L]
    {x : L} (hx : Algebra.IsAlgebraic K x) :
    IsFixedPt (Polynomial.minpoly K x).newtonMap x := by
  sorry
