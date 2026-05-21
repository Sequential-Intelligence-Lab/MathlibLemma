import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_eq_zero_of_subsingleton
    {R M : Type*} [CommSemiring R] [Subsingleton M] [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f = 0 := by
  have h₁ : ∀ (x : M), x = 0 := by
    intro x
    have h₂ : x = (0 : M) := by
      apply Subsingleton.elim
    simpa using h₂
  
  have h₂ : f = 0 := by
    apply LinearMap.ext
    intro x
    have h₃ : x = (0 : M) := h₁ x
    rw [h₃]
    simp [LinearMap.map_zero]
  
  have h₃ : LinearMap.trace R M f = 0 := by
    rw [h₂]
    -- The trace of the zero map is zero.
    have h₄ : LinearMap.trace R M (0 : M →ₗ[R] M) = 0 := by
      -- Use the fact that the trace of the zero map is zero.
      simpa [LinearMap.trace] using LinearMap.trace_zero R M
    simpa using h₄
  
  apply h₃