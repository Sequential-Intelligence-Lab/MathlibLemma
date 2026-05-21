import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.oneDim_to_real
    (hf : ConvexOn ℝ (Set.univ : Set ℝ) f) (x y : ℝ) (t : ℝ) :
    f (t * x + (1 - t) * y) ≤ t * f x + (1 - t) * f y := by
  sorry
