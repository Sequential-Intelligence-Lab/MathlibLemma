import Mathlib

lemma CFC.rpow_le_rpow_of_nonneg_exponent {A} [PartialOrder A] [Ring A] [StarRing A]
  [TopologicalSpace A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} {x : ℝ} (hx : 0 ≤ x) (h : a ≤ b) :
    a ^ x ≤ b ^ x := by
  sorry
