import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.orbit_singleton_invariant
    {τ α} [TopologicalSpace τ] [AddCommMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] (ϕ : Flow τ α) (x : α) :
    IsInvariant ϕ (Flow.orbit ϕ x) := by
  simpa using ϕ.isInvariant_orbit x
