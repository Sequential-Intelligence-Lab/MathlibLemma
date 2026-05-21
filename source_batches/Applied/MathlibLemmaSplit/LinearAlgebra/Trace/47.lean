import Mathlib

lemma LinearMap.trace_id_eq_dim
    {K : Type*} [Field K]
    {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V] :
    LinearMap.trace K V (LinearMap.id) = (finrank K V : K) := by
  sorry
