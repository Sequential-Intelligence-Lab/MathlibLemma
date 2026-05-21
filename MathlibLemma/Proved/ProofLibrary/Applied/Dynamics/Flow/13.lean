import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsInvariant.image_of_surjective {τ α β}
    (ϕ : τ → α → α) (ψ : τ → β → β) (f : α → β)
    (hf : Function.Surjective f)
    (hconj : ∀ t, Function.Semiconj f (ϕ t) (ψ t))
    {s : Set α} (hs : IsInvariant ϕ s) :
    IsInvariant ψ (f '' s) := by
  -- Unfold the definition of invariance for both ϕ and ψ
  unfold IsInvariant at hs ⊢
  -- We must show: for each t, ψ t maps f '' s into f '' s
  intro t x hx
  -- x is in the image f '' s, so x = f a for some a ∈ s
  rcases hx with ⟨a, ha, rfl⟩
  -- Use invariance of s under ϕ to see that ϕ t a ∈ s
  have hϕa : ϕ t a ∈ s := hs t ha
  -- Now show ψ t (f a) lies in f '' s by exhibiting ϕ t a as a preimage
  refine ⟨ϕ t a, hϕa, ?_⟩
  -- Use the semiconjugacy relation f (ϕ t a) = ψ t (f a)
  exact hconj t a
