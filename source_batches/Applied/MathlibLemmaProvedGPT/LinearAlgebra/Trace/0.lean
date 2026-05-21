import Mathlib

@[simp]
lemma LinearMap.trace_zero_of_subsingleton
    {R M : Type*} [CommSemiring R] [Subsingleton M] [AddCommMonoid M] [Module R M] :
    LinearMap.trace R M 0 = 0 := by
  -- `LinearMap.trace R M` is linear, so it sends `0` to `0`.
  simpa using (LinearMap.trace R M).map_zero