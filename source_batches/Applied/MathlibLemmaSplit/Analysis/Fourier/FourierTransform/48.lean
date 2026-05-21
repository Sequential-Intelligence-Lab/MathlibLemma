import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 49: Uniform convergence of partial Fourier integrals on compact sets (skeleton)
lemma Real.fourierIntegral_partial_uniform_convergence
  (f : ℝ → ℂ) (hf : Integrable f) :
  Tendsto (fun R : ℝ => fun w : ℝ => ∫ x in Set.Icc (-R) R, Real.fourierChar (-x * w) * f x)
    atTop (𝓝 (Real.fourierIntegral f)) := by
  sorry
