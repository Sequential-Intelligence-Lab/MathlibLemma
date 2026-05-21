import Mathlib

theorem Martingale.comp_measurable {Ω E F ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedSpace ℝ E] [NormedSpace ℝ F] [CompleteSpace E] [CompleteSpace F]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) {φ : E → F} (hφ : Continuous φ) (hφ0 : φ 0 = 0) :
    Submartingale (fun i ω => ‖φ (f i ω)‖) ℱ μ := by
  sorry
