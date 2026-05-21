import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 84: Fourier transform of exponential times polynomial (skeleton)
lemma Real.fourierIntegral_exp_mul_polynomial
  (a : ℝ) (P : Polynomial ℝ) :
  Real.fourierIntegral (fun x => Real.exp (a * x) * (Polynomial.eval x P)) =
    fun w => Polynomial.eval (Complex.I * w + Complex.ofReal a) (Polynomial.map Complex.ofReal P) * 
      (Real.fourierIntegral (fun x => Real.exp (a * x)) w) := by
  sorry
