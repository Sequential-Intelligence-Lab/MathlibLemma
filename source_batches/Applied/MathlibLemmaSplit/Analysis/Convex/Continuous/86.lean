import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma ConcaveOn.oneDim_to_real
    (hf : ConcaveOn ℝ (Set.univ : Set ℝ) f) (x y : ℝ) (t : ℝ) :
    t * f x + (1 - t) * f y ≤ f (t * x + (1 - t) * y) := by
  sorry

/-! ### Strong convexity variants -/

def StrongConvexOn (K : ℝ) (C : Set E) (f : E → ℝ) : Prop :=
  ∀ ⦃x y⦄, x ∈ C → y ∈ C →
    ∀ t ∈ Icc (0 : ℝ) 1,
      f (t • x + (1 - t) • y) ≤
        t * f x + (1 - t) * f y - (K / 2) * t * (1 - t) * ‖x - y‖^2
