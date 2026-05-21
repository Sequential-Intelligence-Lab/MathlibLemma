import Mathlib

-- 45. Adaptedness of stopped value from progressive measurability.
lemma ProgMeasurable.adapted_stoppedValue
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι]
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Adapted (fun _ => hτ.measurableSpace) (fun _ ω => MeasureTheory.stoppedValue u τ ω) := by
  sorry
