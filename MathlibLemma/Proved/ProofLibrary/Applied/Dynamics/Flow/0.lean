import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsInvariant.inter {τ α} (ϕ : τ → α → α) (s t : Set α)
    (hs : IsInvariant ϕ s) (ht : IsInvariant ϕ t) :
    IsInvariant ϕ (s ∩ t) := by
  -- Unfold the definition of `IsInvariant` (a ∀ over indices and MapsTo)
  intro i
  -- Now we must show: MapsTo (ϕ i) (s ∩ t) (s ∩ t)
  intro x hx
  -- hx : x ∈ s ∩ t
  rcases hx with ⟨hx_s, hx_t⟩
  -- Use invariance of s and t separately
  have hx_s' : ϕ i x ∈ s := hs i hx_s
  have hx_t' : ϕ i x ∈ t := ht i hx_t
  -- Combine to get membership in the intersection
  exact ⟨hx_s', hx_t'⟩
