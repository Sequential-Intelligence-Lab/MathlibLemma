import Mathlib

/-- Newton map preserves algebraic elements over the base ring. -/
lemma Polynomial.algebraic_newtonMap
    {R S : Type*} [CommRing R] [Field S] [Algebra R S]
    (P : R[X]) {x : S}
    (hx : Algebra.IsAlgebraic R x) :
    Algebra.IsAlgebraic R (P.newtonMap x) := by
  sorry
