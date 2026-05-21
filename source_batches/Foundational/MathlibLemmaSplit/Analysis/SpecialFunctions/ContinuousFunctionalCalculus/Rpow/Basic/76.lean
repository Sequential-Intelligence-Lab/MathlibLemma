import Mathlib

lemma CFC.sqrt_eq_of_spectrum_eq {A} [PartialOrder A] [NonUnitalRing A]
  [TopologicalSpace A] [StarRing A]
  [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] {a b : A}
  (h : spectrum ℝ a = spectrum ℝ b) (ha : 0 ≤ a := by cfc_tac) (hb : 0 ≤ b := by cfc_tac) :
    CFC.sqrt a = CFC.sqrt b := by
  sorry
