import Mathlib

lemma CFC.smul_rpow {A} [PartialOrder A] [Ring A] [StarRing A] [TopologicalSpace A]
    [StarOrderedRing A] [Algebra ℝ A]
    [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (c : ℝ) (a : A) (y : ℝ) :
    (algebraMap ℝ A c * a) ^ y = (algebraMap ℝ A c) ^ y * a ^ y := by
  sorry
