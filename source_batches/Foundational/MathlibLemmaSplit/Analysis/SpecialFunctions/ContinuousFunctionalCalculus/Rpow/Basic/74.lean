import Mathlib

lemma CFC.rpow_isSelfAdjoint {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) (x : ℝ) (ha : IsSelfAdjoint a) :
    IsSelfAdjoint (a ^ x) := by
  sorry
