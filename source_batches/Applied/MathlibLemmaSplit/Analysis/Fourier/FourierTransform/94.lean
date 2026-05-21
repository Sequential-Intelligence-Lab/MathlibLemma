import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 95: Real Fourier transform of rectangular pulse is sinc function
lemma Real.fourierIntegral_rectangular_pulse
  (T : ℝ) (hT : 0 < T) :
  Real.fourierIntegral (fun x : ℝ => if |x| ≤ T then (1 : ℂ) else 0) =
    fun w => 2 * Complex.sinc (Real.toReal w * T) := by
  sorry
