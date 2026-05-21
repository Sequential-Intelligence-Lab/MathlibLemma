import Mathlib

lemma CFC.abs_pow_nnrpow
    {A} [NonUnitalRing A] [StarRing A] [TopologicalSpace A]
    [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
    [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
    [PartialOrder A] [StarOrderedRing A] [NonnegSpectrumClass ℝ A]
    (a : A) (n : ℕ) :
    CFC.abs (a ^ n) ^ (2 : ℝ≥0) = (star (a ^ n) * (a ^ n)) := by
  sorry
