import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.restrictNonneg_orbit_eq
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α) (x : α) :
    Flow.orbit ϕ.restrictNonneg x = Flow.forwardOrbit ϕ x := by
  rfl
