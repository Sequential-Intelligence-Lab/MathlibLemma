import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_mul_commute_pow
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g : M →ₗ[R] M)
    (h : Commute f g) (n : ℕ) :
    LinearMap.trace R M (f * g ^ n) =
      LinearMap.trace R M (g ^ n * f) := by
  have h_main : LinearMap.trace R M (f * g ^ n) = LinearMap.trace R M (g ^ n * f) := by
    -- Use the cyclic property of the trace for linear maps
    rw [LinearMap.trace_mul_comm]
    <;>
    simp_all [pow_succ, LinearMap.mul_assoc]
    <;>
    try ring_nf
    <;>
    try simp_all [Commute]
    <;>
    try aesop
  
  exact h_main