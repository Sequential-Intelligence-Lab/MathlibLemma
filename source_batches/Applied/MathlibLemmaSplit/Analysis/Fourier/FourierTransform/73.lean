import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 74: VectorFourier transform interchanges gradient and multiplication by iξ (skeleton)
lemma VectorFourier.fourierIntegral_gradient
  {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]
  (f : V → ℂ) (hf : ContDiff ℝ 1 f) (hcomp : IsCompact (Function.support f)) :
  ∀ w, (∇ (Real.fourierIntegral f) w) =
    (fun v => Complex.I * (Real.inner v w)) ∘ (Real.fourierIntegral f) := by
  sorry
