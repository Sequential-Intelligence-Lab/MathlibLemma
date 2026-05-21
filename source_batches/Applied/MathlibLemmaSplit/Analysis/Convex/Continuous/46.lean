import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.gradient_monotone
    {f : E → ℝ} (hf : ConvexOn ℝ univ f)
    {∇f : E → E}
    (hderiv : ∀ x, HasGradientAt f (∇f x) x) :
    Monotone fun x : E × E => inner (∇f x.1 - ∇f x.2) (x.1 - x.2) := by
  sorry

/-! ### Convexity / concavity of norm-like functions -/
