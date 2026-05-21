import Mathlib

lemma CFC.rpow_mul_rpow {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : Aˣ) (x y : ℝ) :
    (↑a : A) ^ x * (↑a : A) ^ y = (↑a : A) ^ (x + y) := by
  sorry
