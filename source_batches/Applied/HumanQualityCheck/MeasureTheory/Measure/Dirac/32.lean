import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_integral_eq_eval_realNNNorm
    {a : α} {f : α → ℝ} (hf : Measurable f) :
    ∫ x, ‖f x‖ ∂Measure.dirac a = ‖f a‖ := by
  let g := fun x ↦ ‖f x‖
  have hg : Measurable g := hf.norm
  change ∫ x, id (g x) ∂Measure.dirac a = ‖f a‖
  rw [← integral_map hg.aemeasurable]
  · rw [Measure.map_dirac hg]
    rw [integral_dirac]
    dsimp [g]
  · rw [Measure.map_dirac hg]
    exact stronglyMeasurable_id.aestronglyMeasurable
