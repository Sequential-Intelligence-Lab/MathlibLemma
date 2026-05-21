import Mathlib

lemma LinearMap.trace_ringEnd_mul
    {R : Type*} [CommRing R]
    (f g : RingEnd R) :
    LinearMap.trace R R (f.toLinearMap ∘ₗ g.toLinearMap) =
      LinearMap.trace R R (g.toLinearMap ∘ₗ f.toLinearMap) := by
  sorry
