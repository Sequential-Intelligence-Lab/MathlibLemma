import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_lintegral_indicator {a : α} {s : Set α}
    (hs : MeasurableSet s) :
    ∫⁻ x, (s.indicator fun _ => (1 : ℝ≥0∞)) x ∂Measure.dirac a
      = Measure.dirac a s := by
  classical
  -- Reduce the lintegral over `dirac` to evaluation at `a`
  -- and rewrite the value of `dirac` on a measurable set.
  simpa [lintegral_dirac', Measure.dirac, hs]
