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
lemma eLpNorm_tendsto_of_tendsto_ae
    {fₙ : ℕ → α → E}
    (hfₙ : ∀ n, MeasureTheory.MemLp (fₙ n) p μ)
    (hf : MeasureTheory.MemLp f p μ)
    (hconv : (fun n x => fₙ n x) ⇑→ f in MeasureTheory.aeStronglyMeasurable μ)
    (hdom : ∀ n, MeasureTheory.eLpNorm (fun x => fₙ n x - f x) p μ →ᵐ[μ] 0) :
    Tendsto (fun n => MeasureTheory.eLpNorm (fun x => fₙ n x - f x) p μ)
      atTop (𝓝 0) := by
  sorry
