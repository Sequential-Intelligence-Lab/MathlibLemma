import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.isClosed_forwardOrbit_of_proper
    {τ α} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α)
    (hclosed : ∀ t, 0 ≤ t → IsClosedMap (ϕ t))
    (x : α) :
    IsClosed (Flow.forwardOrbit ϕ x) := by
  sorry
