import Mathlib


variable {α β γ E F : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]
variable {C D : Set E} {x y z x₀ : E} {r s t : ℝ}
variable {f g h : E → ℝ} {φ : E → F}

/-! ### Convex / Concave: basic structural lemmas -/
lemma StrongConvexOn.coercive
    {K : ℝ} (hK : 0 < K) (hf : StrongConvexOn K (Set.univ : Set E) f) :
    ∀ M : ℝ, ∃ R, ∀ x, R ≤ ‖x‖ → M ≤ f x := by
  sorry

/-! ### Miscellaneous -/
