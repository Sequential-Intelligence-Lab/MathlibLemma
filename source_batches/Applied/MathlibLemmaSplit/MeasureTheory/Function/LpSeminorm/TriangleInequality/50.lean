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
lemma eLpNorm_compact_support_le_of_small_measure
    (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (K : Set α) (hK : IsCompact K)
    (hμKc : μ Kᶜ ≤ ε)
    (hp0 : 0 < p.toReal) :
    MeasureTheory.eLpNorm (fun x => (K.indicator f) x) p μ
      ≥ MeasureTheory.eLpNorm f p μ - ε := by
  sorry
