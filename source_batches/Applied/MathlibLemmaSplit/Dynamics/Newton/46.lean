import Mathlib

/-- If `P(x)` is nilpotent and the derivative is a unit at each Newton iterate, then all
differences between iterates are nilpotent. -/
lemma Polynomial.isNilpotent_iterate_newtonMap_sub_iterate
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S}
    (h : IsNilpotent (aeval x P))
    (h' : ∀ n, IsUnit (aeval (P.newtonMap^[n] x) (Polynomial.derivative P))) :
    ∀ m n, IsNilpotent (P.newtonMap^[m] x - P.newtonMap^[n] x) := by
  sorry
