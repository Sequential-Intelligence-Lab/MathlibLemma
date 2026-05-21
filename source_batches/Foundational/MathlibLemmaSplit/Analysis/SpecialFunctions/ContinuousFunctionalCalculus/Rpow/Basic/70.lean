import Mathlib

lemma CFC.sqrt_nnnorm_eq_real_sqrt_norm {A} [SeminormedRing A] [StarRing A] [StarOrderedRing A]
  [NonnegSpectrumClass ℝ A]
  [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint] (a : A) :
    CFC.sqrt (‖a‖₊) = (Real.sqrt ‖a‖) := by
  sorry
