import Mathlib

theorem Martingale.comp_bounded {Ω E ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) {φ : E → ℝ} (hφ : LipschitzWith 1 φ) (hφ0 : φ 0 = 0) :
    Submartingale (fun i ω => φ (f i ω)) ℱ μ := by
  sorry
