import Mathlib

/-- The Newton map for the characteristic polynomial of a linear map commutes with conjugation
by linear equivalences. -/
lemma LinearEquiv.conj_newtonMap_charpoly
    {K V W : Type*} [Field K] [FiniteDimensional K V] [FiniteDimensional K W]
    (f : V →ₗ[K] V) (e : V ≃ₗ[K] W) :
    (Polynomial.charpoly f).newtonMap (e.toLinearMap.comp f.comp e.symm.toLinearMap) =
      e.toLinearMap.comp ((Polynomial.charpoly f).newtonMap f).comp e.symm.toLinearMap := by
  sorry
