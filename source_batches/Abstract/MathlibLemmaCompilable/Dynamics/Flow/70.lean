import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.reverse_reverse
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) :
    ϕ.reverse.reverse = ϕ := by
  ext t x; simp [Flow.reverse, Flow.map_add]
