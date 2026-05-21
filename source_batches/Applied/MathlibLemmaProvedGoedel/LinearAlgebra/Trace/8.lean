import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_comp_self
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M (f ∘ₗ f) =
      LinearMap.trace R M (f * f) := by
  have h₁ : f * f = f.comp f := by
    rfl
  
  have h₂ : f ∘ₗ f = f.comp f := by
    simp [LinearMap.comp]
    <;>
    rfl
  
  have h : f * f = f ∘ₗ f := by
    rw [h₁, h₂]
    <;>
    rfl
  
  have h_main : LinearMap.trace R M (f ∘ₗ f) = LinearMap.trace R M (f * f) := by
    rw [h]
    <;>
    rfl
  
  exact h_main