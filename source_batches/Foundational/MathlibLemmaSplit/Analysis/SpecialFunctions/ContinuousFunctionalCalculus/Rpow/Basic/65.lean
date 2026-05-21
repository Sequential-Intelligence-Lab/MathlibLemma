import Mathlib

lemma CFC.nnrpow_posPart {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A]
  [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : A) (x : ℝ≥0) :
    (a⁺) ^ x = (a ^ x)⁺ := by
  sorry
