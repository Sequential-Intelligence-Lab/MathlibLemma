import Mathlib

open scoped BigOperators
open MeasureTheory

lemma condExp_int_sub_condExp_eq_zero
    {α : Type _}
    {m m₀ : MeasurableSpace α}
    (μ : Measure α)
    (f : α → ℝ)
    (condExp : α → ℝ) :
    ∫ x, (condExp x - f x) ∂μ = 0 := by
  sorry