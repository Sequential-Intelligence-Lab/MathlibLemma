import Mathlib

lemma LinearMap_mem_range_iff_exists_preimage
    {R M : Type*} [Semiring R] [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) (y : M) :
    y ∈ LinearMap.range f ↔ ∃ x, f x = y := by
  simpa [LinearMap.mem_range]
