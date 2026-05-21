import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsInvariant.subset {τ α} {ϕ : τ → α → α} {s t : Set α}
    (hs : IsInvariant ϕ s) (ht : IsInvariant ϕ t) (hsub : s ⊆ t) :
    s = t := by
  sorry
