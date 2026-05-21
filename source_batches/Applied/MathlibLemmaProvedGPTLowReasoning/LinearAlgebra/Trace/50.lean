import Mathlib

lemma LinearMap.trace_smul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (r : R) (f : M →ₗ[R] M) :
    LinearMap.trace R M (r • f) =
      r * LinearMap.trace R M f := by
  -- Use linearity of `LinearMap.trace R M` with respect to scalar multiplication.
  -- `map_smulₛₗ` gives: trace (r • f) = r • trace f, and on `R` the scalar
  -- action `•` is just multiplication `*`, so `simpa` finishes.
  simpa using
    (LinearMap.map_smulₛₗ (LinearMap.trace R M)
      (σ := RingHom.id R) r f)