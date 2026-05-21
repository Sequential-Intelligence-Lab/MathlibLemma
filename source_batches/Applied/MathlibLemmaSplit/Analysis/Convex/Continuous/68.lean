import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.isConst_of_bddBelow_bddAbove
    (hf : ConvexOn ℝ C f)
    (hC : Convex ℝ C)
    (hbb : ∀ x ∈ C, ∃ m, m ≤ f x)
    (hba : ∀ x ∈ C, ∃ M, f x ≤ M) :
    ∀ x y ∈ C, f x = f y := by
  sorry

/-! ### Finite-dimensionality and affine hull -/
