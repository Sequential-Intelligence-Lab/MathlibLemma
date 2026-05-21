import Mathlib

/-- The set of fixed points of the Newton map for `P` in an algebra is exactly the set of
points where `P` vanishes and the derivative is a unit. -/
lemma Polynomial.fixedPoints_newtonMap_eq_roots_unit_derivative
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) :
    {x : S | IsFixedPt P.newtonMap x} =
      {x : S | aeval x P = 0 ∧ IsUnit (aeval x (Polynomial.derivative P))} := by
  sorry
