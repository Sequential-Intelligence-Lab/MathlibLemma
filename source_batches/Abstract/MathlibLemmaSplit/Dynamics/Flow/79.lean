import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.isClosed_orbit_of_proper
    {τ α} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α)
    (hclosed : ∀ t, IsClosedMap (ϕ t)) (x : α) :
    IsClosed (Flow.orbit ϕ x) := by
  sorry
