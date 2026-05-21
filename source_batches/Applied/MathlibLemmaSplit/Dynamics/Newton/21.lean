import Mathlib

/-- If the derivative has nilpotent evaluation at some point, then the Newton map is equal to
the identity map after sufficiently many iterations. -/
lemma Polynomial.iterate_newtonMap_eq_id_of_aeval_derivative_nilpotent
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S}
    (h : IsNilpotent (aeval x (Polynomial.derivative P))) :
    ∃ n, P.newtonMap^[n] x = x := by
  sorry
