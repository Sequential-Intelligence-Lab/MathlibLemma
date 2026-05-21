import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 57. Determinant of change of basis matrix equals ±1 for orthonormal basis over ℝ
lemma Basis.det_changeBasis_orthonormal
    (V : Type*) [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (b₁ b₂ : OrthonormalBasis (Fin (FiniteDimensional.finrank ℝ V)) ℝ V) :
    |(LinearMap.toMatrix b₁.toBasis b₂.toBasis
      (LinearIsometry.toLinearMap (b₂.toBasis.repr ≪≫ₗ b₁.toBasis.repr.symm))).det| = 1 := by
  sorry
