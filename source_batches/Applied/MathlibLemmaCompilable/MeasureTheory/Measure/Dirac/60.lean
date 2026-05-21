import Mathlib

variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/

/-- A placeholder predicate saying that a measure is atomic.
    This is defined just to make the lemma statement compilable. -/
def IsAtomicMeasure {α} [MeasurableSpace α] (μ : Measure α) : Prop :=
  True

/-- The Dirac measure at `a` is atomic (with respect to our placeholder predicate). -/
lemma dirac_isAtomic (a : α) :
    IsAtomicMeasure (Measure.dirac a : Measure α) := by
  trivial