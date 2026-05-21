import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem LinearMap.trace_eq_trace_of_eq_on_submodule_top {R : Type*} [CommSemiring R] {M : Type*} [AddCommMonoid M] [Module R M] (f g : M →ₗ[R] M) (h : ∀ x, f x = g x) : LinearMap.trace R M f = LinearMap.trace R M g := by
  have h₁ : f = g := by
    apply LinearMap.ext
    intro x
    exact h x
  
  rw [h₁]
  <;>
  simp_all
  <;>
  aesop