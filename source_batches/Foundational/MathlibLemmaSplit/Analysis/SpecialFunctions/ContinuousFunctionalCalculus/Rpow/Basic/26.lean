import Mathlib

lemma CFC.nnrpow_le_nnrpow {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a ≤ b) (x : ℝ≥0) :
    a ^ x ≤ b ^ x := by
  sorry
