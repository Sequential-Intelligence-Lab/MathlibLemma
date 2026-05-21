import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.isInvariant_iff_closedImage
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (s : Set α) :
    IsInvariant ϕ s ↔
      (∀ t, ϕ t '' s = s) := by
  simpa using ϕ.isInvariant_iff_image_eq s

/-
More interaction with topology: continuity and closed / open maps
-/
