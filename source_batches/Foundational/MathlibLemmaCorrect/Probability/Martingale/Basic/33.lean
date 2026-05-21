import Mathlib

theorem Supermartingale.sub_const {Ω ι} [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Supermartingale f ℱ μ) (c : ℝ) :
    Supermartingale (fun i ω => f i ω - c) ℱ μ := by
  sorry
