import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 16: Parseval-type identity skeleton for inner product of images under Fourier transform
lemma Real.fourierIntegral_inner_integral_relation
  {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
  (f g : V → E) (μ : Measure V)
  (hf : Integrable f μ) (hg : Integrable g μ) :
  ∫ v, ⟪Real.fourierIntegral f v, Real.fourierIntegral g v⟫_ℂ ∂μ =
    ∫ v, ⟪f v, g v⟫_ℂ ∂μ := by
  sorry
