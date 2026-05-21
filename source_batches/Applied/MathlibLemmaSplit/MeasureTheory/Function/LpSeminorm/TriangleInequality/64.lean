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
lemma eLpNorm_add_const_le
    (c : E) (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (hp1 : 1 ≤ p) :
    MeasureTheory.eLpNorm (fun x => f x + c) p μ
      ≤ MeasureTheory.eLpNorm f p μ + MeasureTheory.eLpNorm (fun _ : α => c) p μ := by
  sorry
