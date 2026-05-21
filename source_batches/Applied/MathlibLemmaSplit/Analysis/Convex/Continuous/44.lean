import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConvexOn.hasFDerivAt_subgradient
    [CompleteSpace E]
    (hf : ConvexOn ℝ C f) (hx : x ∈ interior C)
    (g : E →L[ℝ] ℝ)
    (hg : ∀ y ∈ C, f y ≥ f x + g (y - x))
    (hlim : Tendsto (fun h : ℝ × E => (f (x + h.1 • h.2) - f x) / h.1)
              (𝓝 (0, 0)) (𝓝 (g 0))) :
    HasFDerivAt f g x := by
  sorry
