import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.orbit_eq_orbit_of_mem
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) {x y : α} (hy : y ∈ Flow.orbit ϕ x) :
    Flow.orbit ϕ y = Flow.orbit ϕ x := by
  sorry
