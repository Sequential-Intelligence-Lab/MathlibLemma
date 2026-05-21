import Mathlib

lemma CFC.rpow_neg_two {A} [PartialOrder A] [Ring A] [TopologicalSpace A]
  [StarRing A] [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A] (a : Aˣ) :
    (↑a : A) ^ (-2 : ℝ) = (↑(a⁻¹) : A) * (↑(a⁻¹) : A) := by
  sorry
