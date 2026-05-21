import Mathlib

lemma CFC.sqrt_pow_nat {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (n : ℕ) :
    CFC.sqrt (a ^ (2 * n)) = a ^ n := by
  sorry
