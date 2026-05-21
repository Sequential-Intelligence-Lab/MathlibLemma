import Mathlib

-- 92. Stopped value is the limit of stopped processes at deterministic times shrinking to τ.
lemma stoppedValue_as_limit_of_stoppedProcess
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [FirstCountableTopology ι] [Nonempty ι]
  (u : ι → Ω → β)
  (τ : Ω → WithTop ι)
  (t_n : ℕ → ι)
  (hdec : Antitone t_n)
  (hlim : ∀ᵐ ω, Filter.Tendsto (fun n => (t_n n : WithTop ι)) Filter.atTop (nhds (τ ω))) :
  (fun ω => MeasureTheory.stoppedValue u τ ω)
    =ᵐ[MeasureTheory.Measure.dirac (Classical.choice ‹Nonempty Ω›)]
  (fun ω => Filter.lim (Filter.map (fun n => MeasureTheory.stoppedProcess u (fun _ => t_n n) (t_n n) ω) Filter.atTop)) := by
  sorry
