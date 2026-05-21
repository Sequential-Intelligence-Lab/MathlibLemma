import Mathlib

lemma CFC.rpow_half_sq_sqrt {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) :
    (CFC.sqrt a) ^ (2 : ℝ) = a := by
  sorry
