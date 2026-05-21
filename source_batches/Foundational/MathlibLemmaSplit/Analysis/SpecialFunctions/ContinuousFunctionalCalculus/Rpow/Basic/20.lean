import Mathlib

lemma CFC.smul_nnrpow {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
    [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (c : ℝ) (a : A) (y : ℝ≥0) :
    (c • a) ^ y = c • (a ^ y) := by
  sorry
