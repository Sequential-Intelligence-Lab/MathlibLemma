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
lemma eLpNorm_truncate_le
    (N : ℝ) (hN : 0 ≤ N)
    (hf : MeasureTheory.AEStronglyMeasurable f μ) :
    MeasureTheory.eLpNorm (fun x => if ‖f x‖ₑ ≤ N then f x else 0) p μ
      ≤ MeasureTheory.eLpNorm f p μ := by
  sorry

/-! ### LpAddConst properties -/
