import Mathlib

lemma spectrum.mem_of_polynomial_aeval_eq_zero
    {R A : Type*} [Field R] [Ring A] [Algebra R A]
    {a : A} {r : R} {p : Polynomial R}
    (hp : Polynomial.aeval a p = 0)
    (hr : p.Eval r = 0)
    (hpmonic : p.Monic) :
    r ∈ spectrum R a := by
  sorry
