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
lemma eLpNorm_tendsto_exponent
    (hf : ∀ r > 0, MeasureTheory.MemLp f r μ)
    {pₙ : ℕ → ℝ≥0∞} (hpₙ : Monotone pₙ)
    (hlim : Tendsto pₙ atTop (𝓝 p)) :
    Tendsto (fun n => MeasureTheory.eLpNorm f (pₙ n) μ) atTop
      (𝓝 (MeasureTheory.eLpNorm f p μ)) := by
  sorry

/-! ### Relations to `snorm` and `snorm'` -/
