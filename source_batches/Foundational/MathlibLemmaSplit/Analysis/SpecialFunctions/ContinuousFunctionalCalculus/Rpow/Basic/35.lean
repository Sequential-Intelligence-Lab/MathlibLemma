import Mathlib

lemma CFC.rpow_add_of_commute {A} [PartialOrder A] [Ring A] [StarRing A] [TopologicalSpace A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a * b = b * a) (x : ℝ) :
    (a * b) ^ x = a ^ x * b ^ x := by
  sorry
