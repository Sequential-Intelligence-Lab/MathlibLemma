import Mathlib

/-- Newton map on a constant polynomial is the identity map. -/
lemma Polynomial.newtonMap_C (R S : Type*) [CommRing R] [CommRing S] [Algebra R S]
    (c : R) (x : S) :
    (Polynomial.C c : R[X]).newtonMap x = x := by
  sorry
