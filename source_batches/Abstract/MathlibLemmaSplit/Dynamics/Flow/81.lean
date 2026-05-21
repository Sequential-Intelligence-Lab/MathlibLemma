import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.isOpen_orbit_of_openMap
    {τ α} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α)
    (hopen : ∀ t, IsOpenMap (ϕ t)) (x : α) :
    IsOpen (Flow.orbit ϕ x) := by
  sorry
