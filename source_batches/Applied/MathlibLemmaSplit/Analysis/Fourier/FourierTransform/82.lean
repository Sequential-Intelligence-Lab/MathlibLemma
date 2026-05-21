import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 83: Fourier transform swaps differentiation and multiplication for polynomials
lemma Real.fourierIntegral_polynomial_deriv
  (P : Polynomial ℝ) :
  Real.fourierIntegral (fun x => (Polynomial.derivative P).eval x) =
    fun w => (Complex.I * w) * Real.fourierIntegral (fun x => Polynomial.eval x P) w := by
  sorry
