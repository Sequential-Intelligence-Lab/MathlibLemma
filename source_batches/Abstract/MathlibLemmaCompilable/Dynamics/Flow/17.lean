import Mathlib

/-
Invariant and forward invariant sets
-/

lemma IsForwardInvariant.mono
    {τ α} [Preorder τ] [Zero τ]
    {ϕ : τ → α → α} {s t : Set α}
    (hs : IsForwardInvariant ϕ s) (hst : s ⊆ t)
    (ht : ∀ u, 0 ≤ u → Set.MapsTo (ϕ u) t t) :
    IsForwardInvariant ϕ s := by
  sorry