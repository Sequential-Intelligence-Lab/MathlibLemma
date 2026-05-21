import Mathlib

lemma LinearMap.trace_id_sub
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M (LinearMap.id - f) =
      (algebraMap ℕ R (Module.finrank R M)) - LinearMap.trace R M f := by
  -- Use linearity of the trace map with `map_sub`
  -- `map_sub` : f (a - b) = f a - f b
  simpa [LinearMap.trace_id] using
    (map_sub (LinearMap.trace R M) (LinearMap.id : M →ₗ[R] M) f)
