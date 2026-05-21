import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.integrableOn_of_locallyBounded
    (hf : ConvexOn ℝ C f)
    (hC : MeasurableSet C)
    (hμ : μ C < ∞)
    (hlocal : ∀ x ∈ C, ∃ r > 0, ∃ M, ∀ y ∈ C ∩ Metric.ball x r, ‖f y‖ ≤ M) :
    MeasureTheory.IntegrableOn f C μ := by
  sorry
