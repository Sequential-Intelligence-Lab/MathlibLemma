import Mathlib

lemma CFC.sqrt_mul_commute {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A]
  {a b : A} (h : a * b = b * a) :
    CFC.sqrt a * CFC.sqrt b = CFC.sqrt b * CFC.sqrt a := by
  sorry
