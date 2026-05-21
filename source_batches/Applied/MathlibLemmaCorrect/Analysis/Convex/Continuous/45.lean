import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.hasDerivAt_real_subgradient
    (hf : ConvexOn ℝ (Set.univ : Set ℝ) f) (x : ℝ)
    (g : ℝ)
    (hg : ∀ y, f y ≥ f x + g * (y - x))
    (hg' : ∀ y, f y ≥ f x + g * (x - y)) :
    HasDerivAt f g x := by
  sorry
