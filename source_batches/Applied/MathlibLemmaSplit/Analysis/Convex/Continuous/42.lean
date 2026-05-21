import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.lipschitzOnWith_ball_center
    (hf : ConvexOn ℝ (Metric.ball x₀ r) f)
    (hbound : ∀ x ∈ Metric.ball x₀ r, |f x| ≤ M) :
    ∃ K, LipschitzOnWith K f (Metric.ball x₀ (r / 2)) := by
  sorry
