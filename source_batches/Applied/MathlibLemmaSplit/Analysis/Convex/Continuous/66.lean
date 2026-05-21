import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.exists_maxOn_closedBall
    (hf : ConcaveOn ℝ (Metric.closedBall x₀ r) f)
    (hcont : ContinuousOn f (Metric.closedBall x₀ r))
    (hr : 0 < r) :
    ∃ x ∈ Metric.closedBall x₀ r, ∀ y ∈ Metric.closedBall x₀ r, f y ≤ f x := by
  sorry
