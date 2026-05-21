import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 66: Continuity of Fourier transform with respect to L1 norm
lemma Real.fourierIntegral_continuous_at_in_L1
  (f : ℝ → ℂ) (hf : Integrable f) :
  ContinuousAt (fun g : ℝ → ℂ => Real.fourierIntegral g) f := by
  sorry
