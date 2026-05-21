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
lemma eLpNorm_continuous_at
    (hf : MeasureTheory.MemLp f p μ) :
    ContinuousAt (fun (h : α → E) => MeasureTheory.eLpNorm h p μ) f := by
  sorry

/-! ### Products, Fubini/Tonelli, and currying -/

variable {mα : MeasurableSpace α} {mβ' : MeasurableSpace β}
variable {μ' : MeasureTheory.Measure α} {ρ' : MeasureTheory.Measure β}
