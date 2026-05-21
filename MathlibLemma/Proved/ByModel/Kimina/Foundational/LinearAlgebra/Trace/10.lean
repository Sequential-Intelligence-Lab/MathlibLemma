import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem LinearMap.trace_pow_mul_comm
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (n : ℕ) :
    LinearMap.trace R M (f ^ (n + 1)) =
      LinearMap.trace R M (f ^ n * f) := by
  have h1 : f ^ (n + 1) = f ^ n * f := by
    simp [pow_succ, mul_assoc]
  rw [h1]