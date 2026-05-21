import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_smul (a : α) (c : ℝ≥0∞) :
    c • Measure.dirac a = Measure.dirac a ↔ c = 1 := by
  classical
  constructor
  · intro h
    -- Evaluate both measures on `univ`
    have h_univ := congrArg (fun m : Measure α => m univ) h
    -- Simplify the values on `univ`
    -- `(c • μ) univ = c * μ univ`, and `dirac a univ = 1`
    simpa [Measure.smul_apply, Measure.dirac_apply, MeasurableSet.univ] using h_univ
  · intro hc
    -- If `c = 1`, then `1 • μ = μ`
    simpa [hc]