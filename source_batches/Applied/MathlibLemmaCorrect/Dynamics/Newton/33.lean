import Mathlib

/-- For an endomorphism of a finitely generated module over a field, Newton iteration for its
characteristic polynomial converges in finitely many steps to its semisimple part. -/
lemma LinearMap.exists_iterate_newton_charpoly_decomposition
    {K V : Type*} [Field K] [FiniteDimensional K V]
    (f : V →ₗ[K] V) :
    ∃ n : ℕ, ∃ s : V →ₗ[K] V,
      (Polynomial.charpoly f).aeval f = 0 ∧
      (Polynomial.charpoly f).newtonMap^[n] f = s := by
  sorry
