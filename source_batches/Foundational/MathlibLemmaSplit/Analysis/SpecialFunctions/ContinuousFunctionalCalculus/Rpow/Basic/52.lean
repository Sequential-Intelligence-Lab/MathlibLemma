import Mathlib

lemma CFC.nnrpow_zero_of_nonpos {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a : A} {x : ℝ≥0}
  (ha : a ≤ 0) (hx : x ≠ 0) :
    a ^ x = 0 := by
  sorry
