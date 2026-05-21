import Mathlib

lemma LinearMap.trace_tensorProduct_id_id
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N] [Module R M] [Module R N]
    [Module.Free R M] [Module.Free R N] [Module.Finite R M] [Module.Finite R N] :
    LinearMap.trace R (M ⊗[R] N) (LinearMap.id) =
      (LinearMap.trace R M (LinearMap.id)) *
        (LinearMap.trace R N (LinearMap.id)) := by
  sorry
