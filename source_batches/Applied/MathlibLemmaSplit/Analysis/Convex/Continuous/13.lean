import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.slope_mono_twoPoints
    (hf : ConvexOn ℝ C f) {x y z : E}
    (hx : x ∈ C) (hy : y ∈ C) (hz : z ∈ C)
    (hxy : x ≠ y) (hyz : y ≠ z)
    (hlen : ‖x - y‖ ≤ ‖y - z‖) :
    (f y - f x) / ‖y - x‖ ≤ (f z - f y) / ‖z - y‖ := by
  sorry
