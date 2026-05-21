import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 86: Real Fourier transform of measure-level convolution equals product of transforms
lemma Real.fourierIntegral_measure_convolution
  (μ ν : Measure ℝ) :
  Fourier.fourierIntegral Real.fourierChar (μ.convolution ν) =
    fun w => (Fourier.fourierIntegral Real.fourierChar μ (fun x => (1 : ℂ)) w) *
      (Fourier.fourierIntegral Real.fourierChar ν (fun x => (1 : ℂ)) w) := by
  sorry
