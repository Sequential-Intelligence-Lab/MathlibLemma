import Mathlib

/-- Over a field, if `x` is algebraic and `P(x)` is nilpotent, then all Newton iterates are
algebraic. -/
lemma Polynomial.algebraic_iterate_newtonMap_of_aeval_isNilpotent
    {K : Type*} [Field K]
    (P : K[X]) {x : AlgebraicClosure K}
    (hx : Algebra.IsAlgebraic K x)
    (hnil : IsNilpotent (aeval x P)) :
    ∀ n, Algebra.IsAlgebraic K (P.newtonMap^[n] x) := by
  sorry
