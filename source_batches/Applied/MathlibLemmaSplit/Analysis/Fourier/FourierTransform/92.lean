import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 93: VectorFourier integrability of function with polynomial decay
lemma VectorFourier.integrable_of_polynomial_decay
  {𝕜 V : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup V] [NormedSpace 𝕜 V] [MeasurableSpace V] [BorelSpace V]
  (f : V → 𝕜) (N : ℕ)
  (hf : ∀ x, ‖f x‖ ≤ 1 / (1 + ‖x‖)^N) (hN : 1 < N) :
  Integrable f := by
  sorry
