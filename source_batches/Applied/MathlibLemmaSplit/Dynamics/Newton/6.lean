import Mathlib

/-- Newton map on the zero polynomial is the identity map. -/
lemma Polynomial.newtonMap_zero
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S] (x : S) :
    (0 : R[X]).newtonMap x = x := by
  sorry
