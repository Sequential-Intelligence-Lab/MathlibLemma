import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.map_zero_id' {τ α}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) :
    ∀ x, ϕ 0 x = x := by
  intro x; simpa using ϕ.map_zero' x
