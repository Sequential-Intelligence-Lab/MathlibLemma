import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.closure_eq_closure_graph
    (hf : ConvexOn ℝ C f)
    (hcont : ContinuousOn f C) :
    closure {p : E × ℝ | p.1 ∈ C ∧ p.2 = f p.1} =
      {p : E × ℝ | p.1 ∈ closure C ∧ p.2 = f p.1} := by
  sorry

/-! ### Convexity on lines / segments -/
