import Mathlib

lemma CFC.continuous_nnrpow_left {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
    [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [StarOrderedRing A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (y : ℝ≥0) : Continuous fun a : A => CFC.nnrpow a y := by
  sorry
