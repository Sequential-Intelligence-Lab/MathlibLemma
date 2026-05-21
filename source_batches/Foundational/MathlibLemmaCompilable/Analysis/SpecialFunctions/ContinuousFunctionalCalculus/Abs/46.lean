import Mathlib

lemma CFC.abs_isStarNormal {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) (ha : IsStarNormal a) :
    IsStarNormal (CFC.abs a) := by
  sorry
