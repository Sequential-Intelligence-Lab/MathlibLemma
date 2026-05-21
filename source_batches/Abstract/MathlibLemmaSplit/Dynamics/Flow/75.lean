import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.isInvariant_iff_preimage_eq
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (s : Set α) :
    IsInvariant ϕ s ↔ ∀ t, ϕ t ⁻¹' s = s := by
  sorry
