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
lemma eLpNorm_interpolation
    {p q r : ℝ≥0∞} (θ : ℝ)
    (hθ : 0 ≤ θ ∧ θ ≤ 1)
    (hpq : 1 / r.toReal = θ / p.toReal + (1 - θ) / q.toReal)
    (hf_p : MeasureTheory.MemLp f p μ)
    (hf_q : MeasureTheory.MemLp f q μ) :
    MeasureTheory.eLpNorm f r μ
      ≤ (MeasureTheory.eLpNorm f p μ) ^ (θ : ℝ≥0∞) *
        (MeasureTheory.eLpNorm f q μ) ^ ((1 - θ : ℝ)) := by
  sorry

/-! ### Inequalities for differences and sums -/
