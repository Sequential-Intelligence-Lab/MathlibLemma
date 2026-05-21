import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem LinearMap.trace_comp_eq_zero_of_image_le_ker
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g : M →ₗ[R] M) (h : LinearMap.range f ≤ LinearMap.ker g)
    [Module.Free R M] [Module.Finite R M] :
    LinearMap.trace R M (g ∘ₗ f) = 0 := by
  have h1 : g ∘ₗ f = 0 := by
    ext m
    have h2 : f m ∈ LinearMap.range f := by
      use m
      all_goals simp
    have h3 : f m ∈ LinearMap.ker g := h h2
    have h4 : g (f m) = 0 := by
      simpa using h3
    simp [LinearMap.comp_apply, h4]
  rw [h1]
  simp