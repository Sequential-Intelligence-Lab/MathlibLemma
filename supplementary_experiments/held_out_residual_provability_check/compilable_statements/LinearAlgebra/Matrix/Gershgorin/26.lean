import Mathlib

lemma LinearMap_mem_ker_iff_apply_eq_zero
    {R M : Type*} [Semiring R] [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) (x : M) :
    x ∈ LinearMap.ker f ↔ f x = 0 := by
  sorry