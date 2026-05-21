import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 79: Real Fourier transform of function with compact support is uniformly convergent series (skeleton)
lemma Real.fourierIntegral_uniform_series_expansion
  (f : ℝ → ℂ) (hf : Integrable f) (hcomp : IsCompact (Function.support f)) :
  ∃ (a : ℕ → ℂ), Summable a ∧
    Real.fourierIntegral f = fun w => ∑' n, a n * Real.fourierChar (n * w) := by
  sorry
