import Mathlib

lemma CFC.exp_log_selfAdjoint_real'
  {A : Type*} [NormedRing A] [StarRing A] [PartialOrder A]
  [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (a : A) (ha : IsStrictlyPositive a) :
  exp ℝ (CFC.log a) = a := by
  sorry
