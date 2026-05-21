import Mathlib

/-- For an algebraic element over a field, every nilpotent perturbation that is "almost" a root
can be decomposed uniquely via the Newton method. -/
lemma Polynomial.existsUnique_nilpotent_sub_and_aeval_eq_zero_algebraic
    {K L : Type*} [Field K] [CommRing L] [Algebra K L]
    (P : K[X]) {x : L}
    (hx : Algebra.IsAlgebraic K x)
    (h : IsNilpotent (aeval x P))
    (h' : IsUnit (aeval x (Polynomial.derivative P))) :
    ∃! r, IsNilpotent (x - r) ∧ aeval r P = 0 := by
  sorry
