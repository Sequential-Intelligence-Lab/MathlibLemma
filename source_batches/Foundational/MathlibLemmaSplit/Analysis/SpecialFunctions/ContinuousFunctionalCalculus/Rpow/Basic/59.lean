import Mathlib

lemma CFC.rpow_nat {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (n : ℕ) :
    a ^ (n : ℝ) = a ^ n := by
  sorry
