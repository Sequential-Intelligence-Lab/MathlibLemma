import Mathlib

/-- If `P` divides the difference of two iterates of the Newton map composition, then the iterates
have the same fixed points. -/
lemma Polynomial.fixedPoints_newtonMap_of_dvd_comp
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P Q : R[X]) (x : S) (m n : ℕ)
    (hdvd : ∀ y, aeval y P ∣ (P.newtonMap^[m]) y - (P.newtonMap^[n]) y) :
    IsFixedPt P.newtonMap x ↔ IsFixedPt P.newtonMap (P.newtonMap^[m] x) := by
  sorry
