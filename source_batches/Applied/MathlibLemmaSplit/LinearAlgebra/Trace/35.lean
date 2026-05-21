import Mathlib

lemma LinearMap.trace_algebraMap_center
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    {M : Type*} [AddCommGroup M] [Module A M]
    [Module.Free A M] [Module.Finite A M]
    (r : R) :
    LinearMap.trace A M ((algebraMap R A r) • (LinearMap.id : M →ₗ[A] M)) =
      (algebraMap R A ((finrank A M : A) * (algebraMap R A r))) := by
  sorry
