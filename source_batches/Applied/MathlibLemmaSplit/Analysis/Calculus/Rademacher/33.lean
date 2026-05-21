import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 34. Line derivative zero implies local constancy along given direction in convex neighborhood
lemma lineDeriv_zero_imp_locallyConstant_dir
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : E → F} {x v : E} (U : Set E) (hU : IsOpen U) (hx : x ∈ U)
    (hconst : ∀ᵐ y ∂(Measure.restrict (Measure.addHaar E) U),
      lineDeriv ℝ f y v = 0) :
    ∀ᵐ y ∂(Measure.restrict (Measure.addHaar E) U),
      f (y + v) = f y := by
  sorry
