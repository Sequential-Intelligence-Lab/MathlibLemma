import Mathlib

-- 60. Stopped value map preserves independence of increments of Lévy processes.
lemma stoppedValue_indepIncrements
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [AddGroup ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E]
  (X : ι → Ω → E)
  (hlevy : ∀ i j, i < j → MeasureTheory.IndepFun (X j - X i) (X i) μ)
  (τ : Ω → WithTop ι)
  (hτ : Measurable τ) :
  ∀ h : ι, MeasureTheory.IndepFun
    (fun ω => MeasureTheory.stoppedValue X τ ω - X h ω)
    (X h) μ := by
  sorry
