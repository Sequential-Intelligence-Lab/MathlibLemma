import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 68: Fourier transform of translation of radial function is not necessarily radial but has phase (skeleton)
lemma Real.fourierIntegral_radial_translation
  {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]
  (f : V → ℂ) (a : V)
  (h_radial : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
  (hf : Integrable f) :
  Real.fourierIntegral (fun x => f (x - a)) =
    fun w => Real.fourierChar (Real.inner a w) * Real.fourierIntegral f w := by
  sorry
