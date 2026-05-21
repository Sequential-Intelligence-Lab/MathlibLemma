import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 60: Fourier transform invariance under orthogonal group in ℝ^n
lemma Real.fourierIntegral_orthogonal_invariance
  {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]
  (Q : V ≃ₗᵢ[ℝ] V)
  (f : V → ℂ) :
  Real.fourierIntegral (fun x => f (Q x)) =
    fun w => Real.fourierIntegral f (Q w) := by
  sorry
