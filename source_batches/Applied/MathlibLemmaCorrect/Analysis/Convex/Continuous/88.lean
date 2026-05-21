import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma StrongConvexOn.unique_min
    {K : ℝ} (hK : 0 < K) (hf : StrongConvexOn K C f)
    (hC : Convex ℝ C)
    {x₁ x₂ : E} (hx₁ : x₁ ∈ C) (hx₂ : x₂ ∈ C)
    (hmin₁ : ∀ x ∈ C, f x₁ ≤ f x)
    (hmin₂ : ∀ x ∈ C, f x₂ ≤ f x) :
    x₁ = x₂ := by
  sorry
