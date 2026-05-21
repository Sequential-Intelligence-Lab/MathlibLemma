import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 50: Interchange derivative and fourierIntegral in parameter
lemma Real.hasDerivAt_param_under_fourierIntegral
  (f : ℝ → ℝ → ℂ)
  (h_diff : ∀ x, HasDerivAt (fun t => f x t) (∂/∂t, f x) 0)
  (h_int : Integrable (fun p : ℝ × ℝ => f p.1 p.2)) :
  HasDerivAt
    (fun t => Real.fourierIntegral (fun x => f x t))
    (Real.fourierIntegral (fun x => (∂/∂t, f x) 0)) 0 := by
  sorry
