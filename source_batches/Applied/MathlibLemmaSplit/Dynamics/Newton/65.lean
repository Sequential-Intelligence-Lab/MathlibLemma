import Mathlib

/-- The Newton map of the derivative of a polynomial is related to the critical points of the
original polynomial. -/
lemma Polynomial.newtonMap_derivative_characterizes_critical_points
    {K : Type*} [Field K] (P : K[X]) (x : K) :
    IsFixedPt (Polynomial.derivative P).newtonMap x ↔
      aeval x (Polynomial.derivative P) = 0 ∧
      IsUnit (aeval x (Polynomial.derivative (Polynomial.derivative P))) := by
  sorry
