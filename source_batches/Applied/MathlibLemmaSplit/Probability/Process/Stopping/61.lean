import Mathlib

-- 62. Stopped process of a finite variation process has finite variation.
lemma stoppedProcess_finiteVariation
  {Ω ι : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → ℝ)
  (τ : Ω → WithTop ι)
  (hFV : ∀ ω, ∃ C, ∀ partition,
    ∑ i in partition, |u (i+1) ω - u i ω| ≤ C) :
  ∀ ω, ∃ C, ∀ partition,
    ∑ i in partition, |MeasureTheory.stoppedProcess u τ (i+1) ω -
                        MeasureTheory.stoppedProcess u τ i ω| ≤ C := by
  sorry
