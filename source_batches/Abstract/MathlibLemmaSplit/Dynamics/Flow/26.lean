import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsInvariant.interior {τ α}
    [TopologicalSpace α]
    (ϕ : τ → α → α) {s : Set α}
    (hs : IsInvariant ϕ s)
    (hopen : ∀ t, IsOpenMap (ϕ t)) :
    IsInvariant ϕ (interior s) := by
  sorry
