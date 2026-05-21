import Mathlib

lemma CFC.sqrt_mono_increasing {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A] :
    Monotone (CFC.sqrt : A → A) := by
  sorry
