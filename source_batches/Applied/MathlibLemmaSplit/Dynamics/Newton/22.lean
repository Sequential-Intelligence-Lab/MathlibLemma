import Mathlib

/-- If `P(x)` is nilpotent and the derivative is nilpotent at `x`, then some iterate of the Newton
map sends `x` to a genuine root. -/
lemma Polynomial.eventually_root_under_newton_of_aeval_and_derivative_nilpotent
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S}
    (hP : IsNilpotent (aeval x P))
    (hderiv : IsNilpotent (aeval x (Polynomial.derivative P))) :
    ∃ n, aeval (P.newtonMap^[n] x) P = 0 := by
  sorry
