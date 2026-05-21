import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma isStoppingTime_min_hittingBtwn
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β}
    {τ : Ω → WithTop ι} {s : Set β} {N : ι}
    (hτ : IsStoppingTime f τ) (hτbdd : ∀ ω, τ ω ≤ N)
    (hu : Adapted f u) (hs : MeasurableSet s) :
    IsStoppingTime f fun ω =>
      min (τ ω) (hittingBtwn u s (τ ω).untopA N ω : ι) := by
  sorry
