import Mathlib

lemma Complex.isometryOfOrthonormal_inner
    (v : OrthonormalBasis (Fin 2) ℝ F) (z w : ℂ) :
    ⟪Complex.isometryOfOrthonormal v z,
      Complex.isometryOfOrthonormal v w⟫_ℝ = ⟪z, w⟫_ℝ := by
  sorry
