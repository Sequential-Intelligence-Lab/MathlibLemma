import Mathlib

lemma CFC.inv_rpow {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] [NonnegSpectrumClass ℝ A]
  (a : Aˣ) (x : ℝ) :
    (↑a : A) ^ (-x) = (↑(a⁻¹) : A) ^ x := by
  sorry
