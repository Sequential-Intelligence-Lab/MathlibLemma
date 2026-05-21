import Mathlib

lemma CFC.rpow_mul_rpow_commute {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a * b = b * a) (x y : ℝ) :
    (a * b) ^ (x + y) = a ^ x * b ^ x * (a ^ y * b ^ y) := by
  sorry
