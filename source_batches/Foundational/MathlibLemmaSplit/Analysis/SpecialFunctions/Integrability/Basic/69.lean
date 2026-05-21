import Mathlib

lemma intervalIntegrable_comp_affine {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ} {α β : ℝ}
    (hf : IntervalIntegrable f μ (α * a + β) (α * b + β)) :
    IntervalIntegrable (fun x => f (α * x + β)) μ a b := by
  sorry
