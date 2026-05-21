import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsForwardInvariant.image_of_surjective {τ α β}
    [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (ψ : τ → β → β) (f : α → β)
    (hf : Function.Surjective f)
    (hconj : ∀ t, Function.Semiconj f (ϕ t) (ψ t))
    {s : Set α} (hs : IsForwardInvariant ϕ s) :
    IsForwardInvariant ψ (f '' s) := by
  -- Unfold the definition of forward invariance for both ϕ and ψ
  unfold IsForwardInvariant at hs ⊢
  intro t ht x hx
  -- x is in the image of s; get a preimage point x₀ ∈ s with f x₀ = x
  rcases hx with ⟨x₀, hx₀, rfl⟩
  -- Use forward invariance of s under ϕ to get ϕ t x₀ ∈ s
  have hmem : ϕ t x₀ ∈ s := hs ht hx₀
  -- Show ψ t (f x₀) lies in the image via the point ϕ t x₀
  refine ⟨ϕ t x₀, hmem, ?_⟩
  -- Use semiconjugacy: f (ϕ t x₀) = ψ t (f x₀)
  exact hconj t x₀
