import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_measurableKernel_const
    {a : α} {μ : Measure β} :
    (fun x : α => μ) =ᵐ[Measure.dirac a] fun _ => μ := by
  sorry
