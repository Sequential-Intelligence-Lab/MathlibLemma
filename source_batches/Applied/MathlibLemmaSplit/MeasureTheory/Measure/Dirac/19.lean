import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.smul_dirac_eq_dirac_iff {a : α} {μ : Measure α} {c : ℝ≥0∞} :
    c • Measure.dirac a = μ ↔ (μ = 0 ∧ c = 0) ∨ (μ = Measure.dirac a ∧ c = 1) := by
  sorry
