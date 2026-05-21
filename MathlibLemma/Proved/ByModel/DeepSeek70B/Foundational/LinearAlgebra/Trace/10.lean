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
  -- Simplify the expression using the definition of powers and composition.
  simp [pow_succ, mul_assoc, mul_comm, mul_left_comm]
  -- Use the cyclic property of the trace to confirm the equality.
  <;> rfl