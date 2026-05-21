import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsInvariant.preimage {τ α β} (ϕ : τ → α → α) (f : β → α)
    (s : Set α) (hs : IsInvariant ϕ s)
    (hf : ∀ t, MapsTo (ϕ t ∘ f) (f ⁻¹' s) (f ⁻¹' s)) :
    IsInvariant ϕ (f ⁻¹' s) := by
  sorry
