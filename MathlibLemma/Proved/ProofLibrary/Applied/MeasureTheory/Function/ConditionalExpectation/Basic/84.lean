import Mathlib

open MeasureTheory

lemma condExp_int_sub_condExp_eq_zero
    {α : Type _} [MeasurableSpace α] (μ : Measure α)
    (f condExp : α → ℝ)
    (hf : Integrable f μ) (hcond : Integrable condExp μ)
    (hEq : ∫ x, condExp x ∂μ = ∫ x, f x ∂μ) :
    ∫ x, (condExp x - f x) ∂μ = 0 := by
  -- Use the integral of a difference as difference of integrals
  have hInt :
      ∫ x, (condExp x - f x) ∂μ
        = ∫ x, condExp x ∂μ - ∫ x, f x ∂μ := by
    -- `integral_sub` is the standard lemma for this
    simpa using (integral_sub hcond hf)
  -- Now rewrite using the equality of the integrals
  calc
    ∫ x, (condExp x - f x) ∂μ
        = ∫ x, condExp x ∂μ - ∫ x, f x ∂μ := hInt
    _   = 0 := by simpa [hEq]
