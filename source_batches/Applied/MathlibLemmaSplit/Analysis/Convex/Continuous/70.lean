import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.eq_on_affineSpan
    (hf : ConvexOn ℝ C f) (hg : ConvexOn ℝ C g)
    (h : Set.EqOn f g C) :
    Set.EqOn f g (AffineSubspace.affineSpan ℝ C : Set E) := by
  sorry
