import Mathlib

lemma CFC.nnrpow_isSelfAdjoint {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) (x : ℝ≥0) (ha : IsSelfAdjoint a) :
    IsSelfAdjoint (a ^ x) := by
  sorry
