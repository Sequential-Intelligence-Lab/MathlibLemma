import Mathlib

/-- For polynomials with coefficients in a Noetherian ring, the number of distinct Newton
iterations needed to decompose an element as nilpotent plus root is bounded uniformly. -/
lemma Polynomial.bound_on_iterations_newtonMap_Noetherian
    {R S : Type*} [CommRing R] [IsNoetherianRing R] [CommRing S] [Algebra R S]
    (P : R[X]) :
    ∃ N : ℕ, ∀ {x : S}, IsNilpotent (aeval x P) →
      IsUnit (aeval x (Polynomial.derivative P)) →
      ∃ n ≤ N, ∃ r, P.newtonMap^[n] x = r ∧ aeval r P = 0 := by
  sorry
