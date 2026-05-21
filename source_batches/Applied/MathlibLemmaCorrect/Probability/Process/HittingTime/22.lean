import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_isStoppingTime_lt
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β}
    {s : Set β} {n : ι} {i : WithTop ι} (hu : Adapted f u) (hs : MeasurableSet s) :
    MeasurableSet {ω | hittingAfter u s n ω < i} := by
  sorry
