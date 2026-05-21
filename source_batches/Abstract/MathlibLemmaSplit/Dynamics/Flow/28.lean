import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsForwardInvariant.comp_right {τ α β}
    [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (f : α → β) (s : Set β)
    (hf : ∀ t, MapsTo (f ∘ ϕ t) (f ⁻¹' s) s)
    (hs : IsForwardInvariant ϕ (f ⁻¹' s)) :
    IsForwardInvariant (fun t b => f (ϕ t (Classical.choice ?h))) s := by
  sorry

/-
Flows: basic properties
-/
