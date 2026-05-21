import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConcaveOn.superlevelSet_convex
    (hf : ConcaveOn ℝ C f) (hC : Convex ℝ C) (r : ℝ) :
    Convex ℝ {x ∈ C | r ≤ f x} := by
  simpa [QuasiconcaveOn] using (hf.quasiconcaveOn (𝕜 := ℝ)) r
