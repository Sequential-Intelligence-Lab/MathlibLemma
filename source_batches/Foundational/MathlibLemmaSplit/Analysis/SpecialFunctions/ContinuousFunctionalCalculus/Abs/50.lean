import Mathlib

lemma CFC.abs_posPart_le {A}
    [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    {a b : A} (h : a ≤ b) :
    a⁺ ≤ CFC.abs b := by
  sorry
