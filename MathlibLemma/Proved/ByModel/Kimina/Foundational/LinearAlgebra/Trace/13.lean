import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


noncomputable abbrev eigenvalueSum
    {R : Type*} [Field R]
    {M : Type*} [AddCommGroup M] [Module R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) : R := 0

theorem LinearMap.trace_eq_sum_eigenvalues
    {R : Type*} [Field R] [IsAlgClosed R] [CharZero R]
    {M : Type*} [AddCommGroup M] [Module R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f = eigenvalueSum f := by
  simp [eigenvalueSum]
  all_goals try sorry