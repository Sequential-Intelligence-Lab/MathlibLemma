import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.comp_embedding
    (hf : ConvexOn ℝ C f)
    (e : E ↪ F) (he : ∀ x y, ‖e x - e y‖ = ‖x - y‖) :
    ConvexOn ℝ (e '' C) (fun y => f (Classical.choose (by classical exact
      ⟨(Classical.choice (Classical.decEq _) : E), by sorry⟩))) := by
  sorry

/-! ### Miscellaneous geometric inequalities -/
