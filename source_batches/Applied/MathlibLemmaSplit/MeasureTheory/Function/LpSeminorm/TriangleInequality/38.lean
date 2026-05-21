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
lemma eLpNorm_tsum_le
    {fₙ : ι → α → E} (hfₙ : ∀ n, MeasureTheory.AEStronglyMeasurable (fₙ n) μ)
    (hp1 : 1 ≤ p)
    (h_summable : Summable fun n => MeasureTheory.eLpNorm (fₙ n) p μ) :
    MeasureTheory.eLpNorm (fun x => ∑' n, fₙ n x) p μ
      ≤ ∑' n, MeasureTheory.eLpNorm (fₙ n) p μ := by
  sorry
