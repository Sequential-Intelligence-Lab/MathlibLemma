import Mathlib

/-- If two polynomials have the same derivative and agree at a point, then their Newton maps
coincide at that point. -/
lemma Polynomial.newtonMap_eq_newtonMap_of_derivative_eq_aeval_eq
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    {P Q : R[X]} {x : S}
    (hderiv : Polynomial.derivative P = Polynomial.derivative Q)
    (hval : aeval x P = aeval x Q) :
    P.newtonMap x = Q.newtonMap x := by
  sorry
