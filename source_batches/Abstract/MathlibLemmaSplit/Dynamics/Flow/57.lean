import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.orbit_closed_of_proper
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (x : α)
    (hproper : ∀ t, IsClosedMap (ϕ t)) :
    IsClosed (Flow.orbit ϕ x) := by
  sorry
