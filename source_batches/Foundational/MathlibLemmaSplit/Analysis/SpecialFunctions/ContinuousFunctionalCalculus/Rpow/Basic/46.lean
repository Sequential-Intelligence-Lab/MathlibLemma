import Mathlib

lemma CFC.rpow_inj {A} [PartialOrder A] [Ring A] [TopologicalSpace A] [StarRing A]
  [StarOrderedRing A] [Algebra ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  [NonnegSpectrumClass ℝ A]
  (x : ℝ) (hx : x ≠ 0) :
    Function.Injective fun a : A => a ^ x := by
  sorry
