import Mathlib

variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_isFiniteMeasure (a : α) :
    IsFiniteMeasure (Measure.dirac a) := by
  classical
  refine ⟨?_⟩
  -- Show that (Measure.dirac a) univ < ∞ by simplifying to 1 < ∞
  simpa [Measure.dirac] using (one_lt_top : (1 : ℝ≥0∞) < ∞)