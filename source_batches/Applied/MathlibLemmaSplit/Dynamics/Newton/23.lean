import Mathlib

/-- If `P` has all coefficients in the Jacobson radical of `R`, then the Newton map of `P` is the
identity map on any reduced `R`-algebra. -/
lemma Polynomial.newtonMap_eq_id_of_coeff_mem_Jacobson
    {R S : Type*} [CommRing R] [IsReduced S] [CommRing S] [Algebra R S]
    (P : R[X])
    (hcoeff : ∀ i, P.coeff i ∈ Ideal.jacobson (⊥ : Ideal R)) :
    ∀ x : S, P.newtonMap x = x := by
  sorry
