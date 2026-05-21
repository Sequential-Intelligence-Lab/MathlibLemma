import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.exists_affine_le
    (hf : ConvexOn ℝ C f)
    (x₀ ∈ C) :
    ∃ (g : E →ᵃ[ℝ] ℝ), (∀ x ∈ C, g x ≤ f x) ∧ g x₀ = f x₀ := by
  sorry
