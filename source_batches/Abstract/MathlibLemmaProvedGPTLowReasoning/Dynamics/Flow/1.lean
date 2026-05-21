import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsInvariant.union {τ α} (ϕ : τ → α → α) (s t : Set α)
    (hs : IsInvariant ϕ s) (ht : IsInvariant ϕ t) :
    IsInvariant ϕ (s ∪ t) := by
  -- Unfold the definition of invariance
  unfold IsInvariant at hs ht ⊢
  -- We must show: for all times u, ϕ u maps s ∪ t into s ∪ t
  intro u
  -- Now: MapsTo (ϕ u) (s ∪ t) (s ∪ t)
  intro x hx
  -- Split on membership in the union
  rcases hx with hx | hx
  · -- Case x ∈ s
    have hx' : ϕ u x ∈ s := hs u hx
    exact Or.inl hx'
  · -- Case x ∈ t
    have hx' : ϕ u x ∈ t := ht u hx
    exact Or.inr hx'