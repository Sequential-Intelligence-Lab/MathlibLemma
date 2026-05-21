import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 95. Lipschitz regularity of Moreau-Yosida envelope of proper convex lsc function
lemma lipschitz_MoreauYosida
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (f : E → ℝ) (hf : Convex ℝ f) (hprop : Proper f) (hlsc : LowerSemicontinuous f)
    (λ : ℝ) (hλ : 0 < λ) :
    ∃ C : ℝ≥0, LipschitzWith C
      (fun x => infᵣ (fun y => f y + (‖x - y‖^2) / (2 * λ))) := by
  sorry
