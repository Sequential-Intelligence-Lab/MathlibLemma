import Mathlib

lemma intervalIntegrable_max {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f g : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) (hg : IntervalIntegrable g μ a b) :
    IntervalIntegrable (fun x => max (f x) (g x)) μ a b := by
  sorry
