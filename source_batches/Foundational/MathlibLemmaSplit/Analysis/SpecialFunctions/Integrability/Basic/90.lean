import Mathlib

lemma intervalIntegrable_clamp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c d : ℝ} {f : ℝ → ℝ}
    (hf : IntervalIntegrable f μ a b) :
    IntervalIntegrable (fun x => Real.clamp c d (f x)) μ a b := by
  sorry
