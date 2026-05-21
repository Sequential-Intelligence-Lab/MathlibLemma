import Mathlib

lemma LinearMap.trace_id_tensor
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N]
    [Module.Free R M] [Module.Finite R M]
    [Module.Free R N] [Module.Finite R N]
    (g : N →ₗ[R] N) :
    LinearMap.trace R (M ⊗[R] N) (LinearMap.map (LinearMap.id) g) =
      (LinearMap.trace R M (LinearMap.id)) * (LinearMap.trace R N g) := by
  sorry
