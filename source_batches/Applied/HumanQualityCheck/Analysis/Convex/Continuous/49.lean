import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma convexOn_dist_sq_right (x : E) :
    ConvexOn ℝ (Set.univ : Set E) (fun y : E => ‖x - y‖^2) := by
  let aff_map : E →ᵃ[ℝ] E := AffineMap.const ℝ E x - AffineMap.id ℝ E
  have h_norm_sq : ConvexOn ℝ Set.univ (fun z : E => ‖z‖ ^ 2) := by
    apply ConvexOn.pow (convexOn_norm convex_univ)
    intro z _
    exact norm_nonneg z
  exact h_norm_sq.comp_affineMap aff_map
