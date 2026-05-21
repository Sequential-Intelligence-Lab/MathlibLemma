import Mathlib

-- 2. Equality of stopping times from equality of all indicator events.
lemma IsStoppingTime.eq_of_indicator_eq
  {Ω ι : Type*} {m : MeasurableSpace Ω} [LinearOrder ι]
  (f : Filtration ι m)
  (τ₁ τ₂ : Ω → WithTop ι)
  (hτ₁ : MeasureTheory.IsStoppingTime f τ₁)
  (hτ₂ : MeasureTheory.IsStoppingTime f τ₂)
  (h : ∀ i, {ω | τ₁ ω ≤ i} =ᵣ[{m}] {ω | τ₂ ω ≤ i}) :
  τ₁ = τ₂ := by
  sorry
