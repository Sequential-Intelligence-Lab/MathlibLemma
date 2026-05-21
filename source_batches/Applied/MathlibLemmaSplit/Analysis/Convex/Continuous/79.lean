import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConcaveOn.exists_affine_ge
    (hf : ConcaveOn ℝ C f)
    (x₀ ∈ C) :
    ∃ (g : E →ᵃ[ℝ] ℝ), (∀ x ∈ C, f x ≤ g x) ∧ g x₀ = f x₀ := by
  sorry

/-! ### Interaction with closure -/
