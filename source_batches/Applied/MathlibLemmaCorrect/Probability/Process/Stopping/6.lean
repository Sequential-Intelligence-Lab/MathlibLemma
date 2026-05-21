import Mathlib

-- 7. Stopping time measurability of the stopped index function itself.
lemma IsStoppingTime.untopA_measurable
  {Ω ι : Type*} {m : MeasurableSpace Ω} [Preorder ι] [TopologicalSpace ι]
  [OrderTopology ι] [FirstCountableTopology ι]
  {f : Filtration ι m} {τ : Ω → WithTop ι}
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hfin : ∀ᵐ ω, τ ω ≠ ⊤) :
  Measurable (fun ω => (τ ω).untopA) := by
  sorry
