import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.reverse_forwardOrbit_eq_orbit
    {τ α} [LinearOrderedAddCommGroup τ] [TopologicalSpace τ]
    [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (x : α) :
    Flow.forwardOrbit ϕ.reverse x = Flow.orbit ϕ x := by
  sorry
