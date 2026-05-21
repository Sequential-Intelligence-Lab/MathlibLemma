import Mathlib

open MeasureTheory

variable {α E : Type*}
variable [MeasurableSpace α]
variable [NormedAddCommGroup E] [NormedSpace ℝ E]

open scoped ENNReal

/-! ### Scaling and linear maps with eLpNorm -/

/-- Relationship between `eLpNormEssSup` and `essSup` of the extended norm. -/
lemma eLpNormEssSup_eq_essSup_enorm
    (f : α → E) (μ : Measure α) :
    eLpNormEssSup f μ =
      essSup (fun x => (‖f x‖ₑ : ℝ≥0∞)) μ := by
  sorry