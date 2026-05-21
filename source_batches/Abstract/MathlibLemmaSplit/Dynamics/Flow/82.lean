import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.isOpen_forwardOrbit_of_openMap
    {τ α} [TopologicalSpace τ] [AddCommGroup τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α] [Preorder τ] [AddLeftMono τ]
    (ϕ : Flow τ α)
    (hopen : ∀ t, 0 ≤ t → IsOpenMap (ϕ t))
    (x : α) :
    IsOpen (Flow.forwardOrbit ϕ x) := by
  sorry

/-
Miscellaneous compatibility lemmas
-/
