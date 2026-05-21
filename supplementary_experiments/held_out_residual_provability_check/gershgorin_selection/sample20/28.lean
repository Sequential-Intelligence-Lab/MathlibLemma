import Mathlib

lemma LinearMap_comp_self_eq_id_iff_involutive
    {R M : Type*} [Semiring R] [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) :
    f.comp f = LinearMap.id ↔ ∀ x, f (f x) = x := by
  constructor
  · intro h x
    simpa using LinearMap.congr_fun h x
  · intro h
    ext x
    exact h x
