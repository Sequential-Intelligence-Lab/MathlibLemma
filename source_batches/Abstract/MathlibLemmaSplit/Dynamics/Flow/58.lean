import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.forwardOrbit_closed_of_proper_nonneg
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) (x : α)
    (hproper : ∀ t, 0 ≤ t → IsClosedMap (ϕ t)) :
    IsClosed (Flow.forwardOrbit ϕ x) := by
  sorry
