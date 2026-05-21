import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_conj'_id
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M ((LinearEquiv.refl R M).conj f) = LinearMap.trace R M f := by
  have h_conj_eq : (LinearEquiv.refl R M).conj f = f := by
    ext x
    simp [LinearEquiv.conj_apply, LinearEquiv.refl_apply, LinearEquiv.symm_apply_eq]
    <;>
    simp_all [LinearMap.comp_apply]
    <;>
    aesop
  
  have h_main : LinearMap.trace R M ((LinearEquiv.refl R M).conj f) = LinearMap.trace R M f := by
    rw [h_conj_eq]
    <;>
    simp_all
  
  exact h_main