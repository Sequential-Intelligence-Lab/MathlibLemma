import Mathlib

/-- If `P` has degree at least 1 then its derivative is nonzero, hence the Newton map is
genuinely rational on a dense subset. -/
lemma Polynomial.derivative_ne_zero_of_degree_pos
    {R : Type*} [IntegralDomain R] {P : R[X]}
    (hdeg : 0 < P.degree) :
    Polynomial.derivative P ≠ 0 := by
  sorry
