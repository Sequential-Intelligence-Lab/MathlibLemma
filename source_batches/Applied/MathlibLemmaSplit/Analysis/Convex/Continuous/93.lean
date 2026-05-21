import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConcaveOn.image_segment_subset
    (hf : ConcaveOn ℝ C f)
    (hx : x ∈ C) (hy : y ∈ C) :
    Set.seg ℝ (f y) (f x) ⊆ f '' (Set.seg ℝ x y) := by
  sorry
