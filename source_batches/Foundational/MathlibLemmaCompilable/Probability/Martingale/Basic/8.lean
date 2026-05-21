import Mathlib

open MeasureTheory

variable {Ω E ι : Type _}

theorem Martingale.integrable_sup_norm
    [Preorder ι] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E]
    (m : MeasurableSpace Ω) (μ : Measure Ω)
    {ℱ : Filtration ι m} {f : ι → Ω → E}
    (hf : Martingale f ℱ μ)
    [IsFiniteMeasure μ]
    (hfin : ∀ i, Integrable (fun ω => ‖f i ω‖) μ) :
    ∀ i, Integrable (fun ω => ‖f i ω‖) μ := by
  sorry