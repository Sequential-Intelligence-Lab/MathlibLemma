import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 91: Real Fourier transform of smooth compactly supported function is rapidly decreasing
lemma Real.fourierIntegral_rapidDecay_smooth_compact
  (f : ℝ → ℂ) (hf : ContDiff ℝ ∞ f) (hcomp : IsCompact (Function.support f)) :
  ∀ n : ℕ, ∃ C > 0, ∀ w, ‖Real.fourierIntegral f w‖ ≤ C / (1 + |w|)^n := by
  sorry
