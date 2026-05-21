import Mathlib

open LinearMap

lemma LinearMap.trace_smul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (r : R) (f : M →ₗ[R] M) :
    trace R M (r • f) = r * trace R M f := by
  -- `trace R M` is linear, so it commutes with scalar multiplication.
  -- On `R` as an `R`-module, `r • x` is definitionally `r * x`.
  simpa using (trace R M).map_smulₛₗ r f