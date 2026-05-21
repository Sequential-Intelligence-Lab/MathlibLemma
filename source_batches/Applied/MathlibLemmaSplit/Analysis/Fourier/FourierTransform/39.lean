import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 40: Real Fourier transform commutes with multiplication by a bounded function with compact support
lemma Real.fourierIntegral_mul_compact
  (f g : ℝ → ℂ) (hg : Continuous g)
  (hcomp : IsCompact (Function.support g)) (hf : Integrable f) :
  Real.fourierIntegral (fun x => g x * f x) =
    fun w => ∫ x, g x * Real.fourierIntegral f w := by
  sorry
