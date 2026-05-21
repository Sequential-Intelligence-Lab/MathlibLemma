import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 71: Multiplication by polynomial corresponds to differential operators in frequency (skeleton)
lemma Real.fourierIntegral_mul_polynomial
  (f : ℝ → ℂ) (P : Polynomial ℝ) :
  Real.fourierIntegral (fun x => (Polynomial.eval x P : ℝ) * f x) =
    fun w => (Polynomial.eval (Complex.I * w) (Polynomial.map Complex.ofReal P)) *
      Real.fourierIntegral f w := by
  sorry
