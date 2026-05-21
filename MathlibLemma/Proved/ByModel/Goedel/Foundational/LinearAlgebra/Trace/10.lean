import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_pow_mul_comm
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (n : ℕ) :
    LinearMap.trace R M (f ^ (n + 1)) =
      LinearMap.trace R M (f ^ n * f) := by
  have h_main : f ^ (n + 1) = f ^ n * f := by
    rw [pow_succ]
    <;>
    simp [LinearMap.mul_apply]
  
  have h_final : LinearMap.trace R M (f ^ (n + 1)) = LinearMap.trace R M (f ^ n * f) := by
    rw [h_main]
  
  exact h_final