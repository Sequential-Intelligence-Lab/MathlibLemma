import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 81. Lipschitz scalar function on ℝ^n is differentiable along almost every line parallel to axes
lemma LipschitzWith.ae_differentiableAt_axisLines
    {n : ℕ}
    (f : EuclideanSpace ℝ (Fin n) → ℝ) {C : ℝ≥0}
    (hf : LipschitzWith C f) :
    ∀ i : Fin n, ∀ᵐ x ∂(Measure.addHaar _),
      DifferentiableAt ℝ (fun t : ℝ => f (x + t • (Basis.standard ℝ (Fin n)) i)) 0 := by
  sorry
