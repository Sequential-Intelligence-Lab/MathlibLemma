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
lemma eLpNorm_map_le_of_bounded_linearMap
    {mβ : MeasurableSpace β} {ρ : MeasureTheory.Measure β}
    (φ : E →L[ℝ] F) {f : β → E}
    (hf : MeasureTheory.AEStronglyMeasurable f ρ) :
    MeasureTheory.eLpNorm (fun x => φ (f x)) p ρ
      ≤ Real.enorm φ * MeasureTheory.eLpNorm f p ρ := by
  sorry

/-! ### Indicator and restriction lemmas -/
