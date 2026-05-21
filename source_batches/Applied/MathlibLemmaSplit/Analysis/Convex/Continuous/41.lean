import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConcaveOn.locallyHolderOn
    (hC : IsOpen C) (hf : ConcaveOn ℝ C f) {α : ℝ} (hα : (0 : ℝ) < α ∧ α ≤ 1) :
    ∀ x ∈ C, ∃ K : ℝ≥0, ∀ᶠ y in 𝓝 x, ‖f y - f x‖ ≤ K * ‖y - x‖^α := by
  sorry
