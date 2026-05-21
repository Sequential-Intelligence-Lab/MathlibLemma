import Mathlib

/-- If `Q` has zero derivative, then the Newton map of `P.comp Q` can be expressed in terms of
`Q` and the Newton map of `P`. -/
lemma Polynomial.newtonMap_comp_of_derivative_Q_zero
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P Q : R[X]) (x : S)
    (hQ : Polynomial.derivative Q = 0) :
    (P.comp Q).newtonMap x =
      x - (Ring.inverse (aeval x (Polynomial.derivative P) * aeval x (Polynomial.derivative Q)))
          * aeval x (P.comp Q) := by
  sorry
