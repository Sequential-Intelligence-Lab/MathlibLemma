import Mathlib

lemma RCLike.linearIsometry_ofNormEqOne {K : Type*} [RCLike K]
    (f : K →ₗ[ℝ] K) (h : ∀ z, ‖f z‖ = ‖z‖) :
    ∃ u : Kˣ, ∀ z, f z = (u : K) * z ∨ f z = (RCLike.conj (u : K)) * z := by
  sorry
