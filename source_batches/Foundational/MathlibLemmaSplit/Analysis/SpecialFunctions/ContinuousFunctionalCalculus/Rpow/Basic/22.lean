import Mathlib

lemma CFC.smul_sqrt {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
    [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
    (c : ℝ) (a : A) :
    CFC.sqrt (c • a) = Real.sqrt (max c 0) • CFC.sqrt a := by
  sorry
