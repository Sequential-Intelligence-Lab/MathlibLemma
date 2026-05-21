import Mathlib

theorem Martingale.comp_isometry {Ω E F ι} [Preorder ι]
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedSpace ℝ E] [NormedSpace ℝ F] [CompleteSpace E] [CompleteSpace F]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} {ℱ : Filtration ι m0} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ) (T : E →L[ℝ] F) (hiso : Isometry T) :
    Martingale (fun i ω => T (f i ω)) ℱ μ := by
  sorry
