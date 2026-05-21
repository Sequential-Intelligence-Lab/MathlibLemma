import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 50. Determinant of restriction of linear map equals determinant of matrix in basis
lemma LinearMap.det_eq_det_matrix
    {R} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    [FiniteDimensional R M]
    (f : M →ₗ[R] M)
    (b : Basis (Fin (FiniteDimensional.finrank R M)) R M) :
    LinearMap.det f =
      (LinearMap.toMatrix b b f).det := by
  sorry
