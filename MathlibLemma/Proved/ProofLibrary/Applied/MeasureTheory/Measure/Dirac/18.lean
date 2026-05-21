import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_smul_eq_dirac_iff {a : α} {c : ℝ≥0∞} :
    c • Measure.dirac a = Measure.dirac a ↔ c = 1 := by
  classical
  constructor
  · intro h
    -- Compare the measures of `univ` on both sides
    have h_univ := congrArg (fun μ : Measure α => μ univ) h
    -- Simplify: (c • dirac a) univ = c * (dirac a) univ, and (dirac a) univ = 1
    simpa [Measure.smul_apply, Measure.dirac] using h_univ
  · intro hc
    -- If c = 1, then 1 • μ = μ
    simpa [hc]
