import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.integral_le_midpoint
    [FiniteDimensional ℝ E]
    (hf : ConvexOn ℝ C f)
    (hC : Convex ℝ C)
    (hμ : μ C = 1)
    (hx : x ∈ C) :
    ∫ y in C, f y ∂μ ≤ f x := by
  sorry

/-! ### Intrinsic interior variants (once intrinsicInterior is available) -/
