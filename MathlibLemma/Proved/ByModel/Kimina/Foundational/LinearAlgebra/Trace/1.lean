import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma LinearMap.trace_eq_zero_of_subsingleton
    {R M : Type*} [CommSemiring R] [Subsingleton M] [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f = 0 := by
  have h2 : ∀ m : M, m = (0 : M) := by
    intro m
    have h4 : Subsingleton M := by infer_instance
    have h5 : m = (0 : M) := by
      apply Subsingleton.elim
    exact h5
  have h3 : f = (0 : M →ₗ[R] M) := by
    ext m
    have hm : m = (0 : M) := h2 m
    rw [hm]
    simp [LinearMap.map_zero]
  rw [h3]
  simp [LinearMap.trace, LinearMap.zero_apply]