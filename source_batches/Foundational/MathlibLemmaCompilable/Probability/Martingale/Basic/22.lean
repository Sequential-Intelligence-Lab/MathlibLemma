import Mathlib

open MeasureTheory

variable {Ω ι : Type*}

/-- A toy lemma: we don't prove it, we just want the statement to compile. -/
theorem Martingale.bddInL2_meanSquare
    [Preorder ι]
    (m0 : MeasurableSpace Ω) (μ : Measure Ω) [IsFiniteMeasure μ]
    (ℱ : Filtration ι m0) (f : ι → Ω → ℝ)
    (hf : Martingale f ℱ μ)
    (hL2 : ∀ i, Integrable (fun ω => (f i ω)^2) μ) :
    True := by
  sorry