import Mathlib

/-- Newton iteration stabilizes at a root in a reduced algebra. -/
lemma Polynomial.iterate_newtonMap_eventually_constant_at_root
    {R S : Type*} [CommRing R] [IsReduced S] [CommRing S] [Algebra R S]
    (P : R[X]) {r : S}
    (hr : aeval r P = 0)
    (hu : IsUnit (aeval r (Polynomial.derivative P))) :
    ∀ᶠ n in Filter.atTop, P.newtonMap^[n] r = r := by
  sorry
