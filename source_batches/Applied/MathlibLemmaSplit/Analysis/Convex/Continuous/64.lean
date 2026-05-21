import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConcaveOn.upperSemicontinuous_nhds
    (hf : ConcaveOn ℝ C f)
    (hC : Convex ℝ C)
    (hx : x ∈ interior C) :
    Filter.IsUpperSemicontinuousAt f x := by
  sorry

/-! ### Interaction with extrema and compactness -/
