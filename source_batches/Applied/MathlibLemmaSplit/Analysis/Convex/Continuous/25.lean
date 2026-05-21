import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConcaveOn.mul_nonpos (hf : ConcaveOn ℝ C f) (hg : ConvexOn ℝ C g)
    (hnonpos : ∀ x ∈ C, g x ≤ 0) :
    ConcaveOn ℝ C fun x => f x * g x := by
  sorry
