import Mathlib

variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Corrected lemma about `dirac` and basic measure theory

The original statement with `s ⊆ t` is false.
Here we use the natural null-mono direction `t ⊆ s`. -/
lemma Measure.dirac_null_mono {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (hst : t ⊆ s) :
    (Measure.dirac a) s = 0 → (Measure.dirac a) t = 0 := by
  classical
  intro hs0
  -- From (dirac a) s = 0, we deduce a ∉ s.
  have h_not_mem_s : a ∉ s := by
    -- Depending on the exact lemma name in your mathlib version,
    -- this simp may use `Measure.dirac_apply`.
    -- The usual form is: `Measure.dirac a s = (if a ∈ s then 1 else 0)`.
    have := hs0
    -- Rewrite the measure via the dirac formula
    -- and simplify the if-then-else to show a ∉ s.
    by_contra hmem
    -- If `a ∈ s`, then the Dirac measure is 1, contradicting `= 0`.
    have : (Measure.dirac a) s = 1 := by
      simpa [Measure.dirac_apply, hs, hmem]  -- adjust lemma name if needed
    simpa [this] using hs0

  -- From t ⊆ s and a ∉ s, we get a ∉ t.
  have h_not_mem_t : a ∉ t := fun hat => h_not_mem_s (hst hat)

  -- Now compute (dirac a) t using a ∉ t.
  simpa [Measure.dirac_apply, ht, h_not_mem_t]
