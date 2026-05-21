import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConcaveOn.comp_isometryOn
    (hf : ConcaveOn ℝ C f) {φ : E → F} (hφ : Isometry φ) :
    ConcaveOn ℝ (φ ⁻¹' C) (fun x => f (φ x)) := by
  sorry
