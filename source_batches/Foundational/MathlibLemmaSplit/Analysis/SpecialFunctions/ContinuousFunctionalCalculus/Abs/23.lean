import Mathlib

lemma CFC.abs_of_isSelfAdjoint {A} [NonUnitalRing A] [StarRing A]
    [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A]
    {a : A} (ha : IsSelfAdjoint a) :
    CFC.abs a = CFC.cfcₙ (‖·‖) a := by
  sorry
