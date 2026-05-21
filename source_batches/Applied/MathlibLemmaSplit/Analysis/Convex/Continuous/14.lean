import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.secant_slope_le_subderiv
    (hf : ConvexOn ℝ C f) {x y : E} (hx : x ∈ C) (hy : y ∈ C)
    (g : E →L[ℝ] ℝ)
    (hg : ∀ z ∈ C, f z ≥ f x + g (z - x)) :
    (f y - f x) ≤ g (y - x) := by
  sorry
