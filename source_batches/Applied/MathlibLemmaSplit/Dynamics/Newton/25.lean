import Mathlib

/-- Newton map is compatible with polynomial composition in a controlled way. -/
lemma Polynomial.newtonMap_comp
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P Q : R[X]) (x : S) :
    (P.comp Q).newtonMap x =
      x - (Ring.inverse (aeval x (Polynomial.derivative (P.comp Q))))
          * aeval x (P.comp Q) := by
  sorry
