import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 17: Real-line Fourier transform: derivative of transform corresponds to multiplication by iξ
lemma Real.fourierIntegral_deriv_frequency
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  (f : ℝ → E) (hf : Integrable f) (hf' : Integrable (fun x => x • f x)) :
  HasDerivAt (Real.fourierIntegral f) (Real.fourierIntegral (fun x => (-(2 : ℝ) * Real.pi) * x • f x)) 0 := by
  sorry
