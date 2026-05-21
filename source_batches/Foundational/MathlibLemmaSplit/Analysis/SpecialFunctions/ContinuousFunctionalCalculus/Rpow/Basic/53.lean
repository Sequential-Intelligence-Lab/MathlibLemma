import Mathlib

lemma CFC.rpow_zero_of_nonpos {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a : A} {x : ℝ}
  (ha : a ≤ 0) (hx : x ≠ 0) :
    a ^ x = 0 := by
  sorry
