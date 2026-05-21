import Mathlib

lemma CFC.sqrt_eq_zero_of_spectrum_nonpos {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A]
  {a : A} (h : ∀ x ∈ spectrum ℝ a, x ≤ 0) :
    CFC.sqrt a = 0 := by
  sorry
