import Mathlib

/-- A polynomial and its derivative generate the unit ideal if and only if the Newton map is
defined everywhere as a rational map. -/
lemma Polynomial.ideal_span_P_derivative_eq_top_iff
    {R : Type*} [CommRing R] (P : R[X]) :
    Ideal.span {aeval Polynomial.X P, aeval Polynomial.X (Polynomial.derivative P)} = ⊤ ↔
      ∀ (S : Type*) [CommRing S] [Algebra R S] (x : S),
        IsUnit (aeval x (Polynomial.derivative P)) ∨ aeval x P = 0 := by
  sorry
