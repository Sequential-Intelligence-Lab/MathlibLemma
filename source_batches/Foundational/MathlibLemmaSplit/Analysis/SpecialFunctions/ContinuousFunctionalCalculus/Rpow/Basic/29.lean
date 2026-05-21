import Mathlib

lemma CFC.sq_le_iff_le_sqrt {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  {a b : A} (hb : 0 ≤ b := by cfc_tac) :
    a * a ≤ b ↔ a ≤ CFC.sqrt b := by
  sorry
