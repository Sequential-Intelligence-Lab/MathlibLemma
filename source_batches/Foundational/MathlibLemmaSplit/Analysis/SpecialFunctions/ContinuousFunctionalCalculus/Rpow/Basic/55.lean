import Mathlib

lemma CFC.rpow_bit1 {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (x : ℝ) :
    a ^ (bit1 x) = a ^ x * a ^ x * a := by
  sorry
