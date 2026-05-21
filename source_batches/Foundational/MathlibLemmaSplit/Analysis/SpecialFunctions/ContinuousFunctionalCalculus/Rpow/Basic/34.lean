import Mathlib

lemma CFC.nnrpow_succ {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (n : ℕ) :
    a ^ (n.succ : ℝ≥0) = a ^ (n : ℝ≥0) * a := by
  sorry
