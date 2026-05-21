import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 47: Real Fourier transform of indicator of an interval (skeleton)
lemma Real.fourierIntegral_indicator_Icc
  (a b : ℝ) (h : a < b) :
  Real.fourierIntegral (Set.indicator (Set.Icc a b) (fun _ => (1 : ℂ))) =
    fun w => (Real.fourierChar (a * w) - Real.fourierChar (b * w)) / (Complex.I * w) := by
  sorry
