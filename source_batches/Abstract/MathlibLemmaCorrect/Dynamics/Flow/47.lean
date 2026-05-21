import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.orbit_isInvariant
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] (ϕ : Flow τ α) (x : α) :
    IsInvariant ϕ (Flow.orbit ϕ x) := by
  simpa using Flow.isInvariant_orbit (ϕ:=ϕ) x
