import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 52: Fourier integral of Lp functions is bounded by Lp norm (for p > 1, skeleton)
lemma Real.fourierIntegral_Lp_bound
  (p : ℝ) (hp : 1 ≤ p) (hp' : p ≤ 2)
  (f : ℝ → ℂ) (hf : Memℒp f p) :
  ∀ w, ‖Real.fourierIntegral f w‖ ≤ ‖f‖_ℒp := by
  sorry
