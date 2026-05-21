import Mathlib

open scoped ENNReal

open MeasureTheory

variable {α β γ δ E F G ι ι' : Type*}
variable {m : MeasurableSpace α} {mβ : MeasurableSpace β} {mγ : MeasurableSpace γ}
variable {μ ν : Measure α} {ρ : Measure β}
variable [NormedAddCommGroup E] [NormedAddCommGroup F] [NormedAddCommGroup G]
variable [NormedSpace ℝ E] [NormedSpace ℝ F]
variable {p q r : ℝ≥0∞} {qR : ℝ}
variable {f g h : α → E} {k : α → F}

/-! ### Scaling and linear maps with eLpNorm -/

lemma eLpNorm_pos_iff
    (hf : AEStronglyMeasurable f μ)
    (hp0 : 0 < p.toReal) :
    0 < eLpNorm f p μ ↔ ¬ f =ᵐ[μ] 0 := by
  have hp_ne0 : p ≠ 0 := by
    intro hp
    simpa [hp] using hp0
  have hz : eLpNorm f p μ = 0 ↔ f =ᵐ[μ] 0 :=
    MeasureTheory.eLpNorm_eq_zero_iff (μ := μ) (f := f) (p := p) hf hp_ne0
  calc
    0 < eLpNorm f p μ ↔ eLpNorm f p μ ≠ 0 := by
      simpa [pos_iff_ne_zero]
    _ ↔ ¬ f =ᵐ[μ] 0 := by
      simpa using (not_congr hz)
