import Mathlib

lemma CFC.spectrum_nnrpow {A} [PartialOrder A] [NonUnitalRing A] [TopologicalSpace A]
  [StarRing A] [Module ℝ A] [SMulCommClass ℝ A A] [IsScalarTower ℝ A A]
  [StarOrderedRing A]
  [NonUnitalContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (x : ℝ≥0) (ha : 0 ≤ a := by cfc_tac) :
    spectrum ℝ≥0 (a ^ x) = (fun t : ℝ≥0 => t ^ (x : ℝ)) '' spectrum ℝ≥0 a := by
  sorry
