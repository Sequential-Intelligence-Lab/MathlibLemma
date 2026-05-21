import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsInvariant.image_eq_self_of_surjective {τ α β}
    (ϕ : τ → α → α) (ψ : τ → β → β) (f : α → β)
    (hf : Function.Surjective f)
    (hconj : ∀ t, Function.Semiconj f (ϕ t) (ψ t))
    {s : Set α} (hs : IsInvariant ϕ s) :
    f '' s = ⋂ t : τ, ψ t ⁻¹' (f '' s) := by
  sorry
