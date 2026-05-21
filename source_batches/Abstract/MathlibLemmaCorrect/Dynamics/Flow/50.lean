import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.orbit_univ_invariant
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) :
    IsInvariant ϕ (Set.univ : Set α) := by
  intro t x hx; trivial
