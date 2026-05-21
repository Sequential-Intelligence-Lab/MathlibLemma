import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_measurable
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β} {s : Set β} {n : ι}
    (hu : Adapted f u) (hs : MeasurableSet s) :
    Measurable (hittingAfter u s n) := by
  sorry
