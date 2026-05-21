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
lemma eLpNorm_sum_le_of_nonneg [ContinuousAdd E]
    {s : Finset ι} {f : ι → α → E}
    (hf : ∀ i ∈ s, MeasureTheory.AEStronglyMeasurable (f i) μ)
    (hp1 : 1 ≤ p) :
    MeasureTheory.eLpNorm (fun x => ∑ i in s, f i x) p μ
      ≤ ∑ i in s, MeasureTheory.eLpNorm (f i) p μ := by
  sorry
