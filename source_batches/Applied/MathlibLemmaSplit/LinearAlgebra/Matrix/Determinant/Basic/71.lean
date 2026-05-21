import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 72. Determinant equals volume scaling factor for linear map over ℝ
lemma LinearMap.det_eq_volumeScaling
    {V} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [FiniteDimensional ℝ V]
    (f : V →ₗ[ℝ] V) :
    Real.abs (LinearMap.det f) =
      Measure.hausdorffMeasure 0 (f ⁻¹' {0}) := by
  sorry
