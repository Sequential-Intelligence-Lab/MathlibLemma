import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
--------------------------------------------------------------------------------
-- Measurability / stopping-time related lemmas
--------------------------------------------------------------------------------

lemma hittingBtwn_measurable
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [Countable ι]
    [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
    [TopologicalSpace β] [PseudoMetrizableSpace β] [MeasurableSpace β] [BorelSpace β]
    {f : Filtration ι m} {u : ι → Ω → β} {s : Set β} {n m₀ : ι}
    (hu : Adapted f u) (hs : MeasurableSet s) :
    Measurable (hittingBtwn u s n m₀) := by
  sorry
