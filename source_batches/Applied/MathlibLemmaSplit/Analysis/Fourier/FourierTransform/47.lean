import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 48: Integrability of Fourier kernel against L2 function
lemma Real.integrable_kernel_mul_L2
  (f : ℝ → ℂ) (hf : Integrable (fun x => ‖f x‖^2)) :
  Integrable (fun p : ℝ × ℝ => Real.fourierChar (p.1 * p.2) * f p.1) := by
  sorry
