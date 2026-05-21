import Mathlib

lemma CFC.abs_smul_real
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A]
    (r : ℝ) (a : A) :
    CFC.abs (r • a) = |r| • CFC.abs a := by
  sorry
