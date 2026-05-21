import Mathlib

lemma CFC.rpow_two {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    a ^ (2 : ℝ) = a * a := by
  sorry
