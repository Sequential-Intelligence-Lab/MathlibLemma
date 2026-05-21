import Mathlib

/-- If `P` splits completely and all roots are simple, then the derivative does not vanish
at any root. -/
lemma Polynomial.aeval_derivative_ne_zero_of_simple_roots
    {R S : Type*} [Field R] [Field S] [Algebra R S]
    {P : R[X]} {x : S}
    (hx : aeval x P = 0)
    (hsep : P.Separable) :
    aeval x (Polynomial.derivative P) ≠ 0 := by
  sorry
