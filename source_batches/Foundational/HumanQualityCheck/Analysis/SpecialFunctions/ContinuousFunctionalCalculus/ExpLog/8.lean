import Mathlib

/--
If `a` is not self-adjoint, both `CFC.log a` and `CFC.log (r • a)` default to `0`
The equation reduces to `0 = algebraMap ℝ A (Real.log r) + 0`
Since `Real.log r ≠ 0` in general, this is false
-/
lemma CFC.log_smul_real'
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  {r : ℝ} (a : A) (hr : 0 < r)
  (ha_spec : ∀ x ∈ spectrum ℝ a, 0 < x) :
  CFC.log (r • a) = algebraMap ℝ A (Real.log r) + CFC.log a := by
  sorry
