import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 53. Rademacher theorem for Lipschitz vector fields along integral curves
lemma integralCurve_hasDerivAt_of_Lipschitz_vectorField
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E]
    {V : E → E} {C : ℝ≥0}
    (hV : LipschitzWith C V) :
    ∀ (x₀ : E), ∀ᵐ t ∂(Measure.real), HasDerivAt
      (fun s : ℝ => Classical.choose (Metric.exists_fixedPoint_of_contracting
          (fun x => x + s • V x) sorry)) -- dummy expression
      (fun s => V (Classical.choose _)) t := by
  sorry
