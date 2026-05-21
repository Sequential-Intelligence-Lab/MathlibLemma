import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 57. Lipschitz regularity on R^n implies Morrey's inequality in W^{1,p}
lemma lipschitz_implies_W1p
    {n : ℕ} {p : ℝ} (hp : 1 < p)
    (f : EuclideanSpace ℝ (Fin n) → ℝ) {C : ℝ≥0}
    (hf : LipschitzWith C f) :
    (∫ x, ‖fderiv ℝ f x‖^p ∂(Measure.addHaar _) ) < ∞ := by
  sorry
