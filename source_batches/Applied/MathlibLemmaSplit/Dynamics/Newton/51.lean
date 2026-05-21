import Mathlib

/-- If the derivative of `P` vanishes identically, then the Newton map reduces to the identity
for all augmentations `P(x)` nilpotent. -/
lemma Polynomial.newtonMap_eq_id_of_derivative_zero_on_nilpotent
    {R S : Type*} [CommRing R] [CommRing S] [Algebra R S]
    (P : R[X]) (hderiv : Polynomial.derivative P = 0) :
    ∀ {x : S}, IsNilpotent (aeval x P) → P.newtonMap x = x := by
  sorry
