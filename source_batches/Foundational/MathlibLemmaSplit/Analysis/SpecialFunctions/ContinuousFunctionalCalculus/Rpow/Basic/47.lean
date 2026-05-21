import Mathlib

lemma CFC.sqrt_eq_of_mul_self_eq {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A] [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a b : A}
  (hb : 0 ≤ b := by cfc_tac) (h : b * b = a) :
    CFC.sqrt a = b := by
  sorry
