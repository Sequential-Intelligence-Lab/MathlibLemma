import Mathlib

/-- If two polynomials have Newton maps that agree modulo a nilpotent ideal, then the corresponding
roots are congruent modulo that ideal. -/
lemma Polynomial.newtonMap_congr_mod_nilpotent
    {R : Type*} [CommRing R] (I : Ideal R) (hI : I.IsNilpotent)
    (P Q : R[X])
    (hPQ : ∀ x, (P.newtonMap x - Q.newtonMap x) ∈ I) :
    ∀ r, aeval r P = 0 → ∃ s, aeval s Q = 0 ∧ r - s ∈ I := by
  sorry
