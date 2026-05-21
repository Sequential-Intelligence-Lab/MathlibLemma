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
lemma eLpNorm_fubini_eq
    {f : α × β → E}
    (hf : MeasureTheory.AEStronglyMeasurable f (μ.prod ρ)) (hp1 : 1 ≤ p) :
    MeasureTheory.eLpNorm f p (μ.prod ρ)
      = MeasureTheory.eLpNorm
          (fun x => MeasureTheory.eLpNorm (fun y => f (x, y)) p ρ) p μ := by
  sorry
