import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_isStoppingTime_le
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β}
    {s : Set β} {n m₀ i : ι} (hu : Adapted f u) (hs : MeasurableSet s) :
    MeasurableSet {ω | hittingBtwn u s n m₀ ω ≤ i} := by
  sorry
