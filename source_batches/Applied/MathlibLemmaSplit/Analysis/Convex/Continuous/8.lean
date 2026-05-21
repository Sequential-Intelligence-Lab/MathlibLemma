import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.comp_affineMap_image
    (hf : ConvexOn ℝ C f) (φ : E →ᵃ[ℝ] F) :
    ConvexOn ℝ (φ '' C) (fun y => ⨅ x : {x // x ∈ C}, if h : φ x = y then f x else 0) := by
  sorry
