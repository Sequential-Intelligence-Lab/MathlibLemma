import Mathlib


variable {α β γ δ E F G ι ι' : Type*}
variable {m : MeasurableSpace α} {mβ : MeasurableSpace β} {mγ : MeasurableSpace γ}
variable {μ ν : MeasureTheory.Measure α} {ρ : MeasureTheory.Measure β}
variable [NormedAddCommGroup E] [NormedAddCommGroup F] [NormedAddCommGroup G]
variable [NormedSpace ℝ E] [NormedSpace ℝ F]
variable [TopologicalSpace E] [TopologicalSpace F]
variable [MeasureTheory.σFinite μ] [MeasureTheory.σFinite ν]
variable {p q r : ℝ≥0∞} {qR : ℝ}
variable {f g h : α → E} {k : α → F}

/-! ### Scaling and linear maps with eLpNorm -/

open MeasureTheory
lemma MemLp_of_forall_restrict_eLpNorm_lt_top
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (h : ∀ s : Set α, MeasurableSet s →
      MeasureTheory.eLpNorm (s.indicator f) p μ < ∞) :
    MeasureTheory.MemLp f p μ := by
  sorry

/-! ### Limit and convergence lemmas in eLpNorm -/
