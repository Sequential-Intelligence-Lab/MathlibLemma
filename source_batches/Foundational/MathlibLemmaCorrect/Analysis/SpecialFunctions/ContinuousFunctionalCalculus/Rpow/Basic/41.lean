import Mathlib

lemma CFC.spectrum_rpow_real {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : A) (x : ℝ) (ha : 0 ≤ a := by cfc_tac) :
    spectrum ℝ≥0 (a ^ x) = (fun t : ℝ≥0 => t ^ x) '' spectrum ℝ≥0 a := by
  sorry
