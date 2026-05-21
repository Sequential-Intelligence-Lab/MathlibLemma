import Mathlib

lemma CFC.nnrpow_inj {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (x : ℝ≥0) (hx : x ≠ 0) :
    Function.Injective fun a : A => a ^ x := by
  sorry
