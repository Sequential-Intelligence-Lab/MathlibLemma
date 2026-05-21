import Mathlib

/-- A periodic point of the Newton map is either a root or lies at a point where the derivative
is not invertible at some iterate. -/
lemma Polynomial.periodicPt_newtonMap_root_or_singular
    {R S : Type*} [Field R] [CommRing S] [Algebra R S]
    (P : R[X]) {x : S} {n : ℕ}
    (hper : IsPeriodicPt P.newtonMap x n) :
    aeval (P.newtonMap^[n] x) P = 0 ∨
      ¬ IsUnit (aeval (P.newtonMap^[n] x) (Polynomial.derivative P)) := by
  sorry
