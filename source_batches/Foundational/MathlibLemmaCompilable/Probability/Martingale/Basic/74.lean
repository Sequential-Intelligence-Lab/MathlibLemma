import Mathlib

open MeasureTheory

theorem Supermartingale.ae_tendsto_L1
    {Ω ι : Type*}
    [Preorder ι]
    {m0 : MeasurableSpace Ω} {μ : Measure Ω} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ}
    (hf : Supermartingale f ℱ μ)
    (hbound : ∀ i, Integrable (fun ω => |f i ω|) μ) :
    True := by
  sorry