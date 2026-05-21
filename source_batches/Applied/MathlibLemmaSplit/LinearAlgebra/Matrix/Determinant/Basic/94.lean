import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 95. Determinant respects tensor product of linear maps
lemma LinearMap.det_tmul
    {R} [CommRing R]
    {V W : Type*} [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W]
    [FiniteDimensional R V] [FiniteDimensional R W]
    (f : V →ₗ[R] V) (g : W →ₗ[R] W) :
    LinearMap.det (TensorProduct.map f g) =
      (LinearMap.det f) ^ (FiniteDimensional.finrank R W) *
      (LinearMap.det g) ^ (FiniteDimensional.finrank R V) := by
  sorry
