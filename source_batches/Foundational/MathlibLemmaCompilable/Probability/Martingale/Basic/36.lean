import Mathlib

open MeasureTheory

theorem Martingale.sq_integrable
    {α ι} [Preorder ι]
    {m0 : MeasurableSpace α} {μ : Measure α} [IsFiniteMeasure μ]
    {ℱ : Filtration ι m0} {f : ι → α → ℝ}
    (hf : Martingale f ℱ μ)
    (hL2 : ∀ i, Integrable (fun ω => (f i ω) ^ (2 : ℝ)) μ) :
    True := by
  sorry