import Mathlib

-- 30. Stopped process of a càdlàg process is càdlàg.
lemma cadlag_stoppedProcess
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι] [MetricSpace β]
  (u : ι → Ω → β)
  (hcadlag : ∀ ω, Filter.HasCountableBasis (nhds (0 : ι)) (fun n : ℕ => True) (fun _ => Set.univ))
  (τ : Ω → WithTop ι) :
  ∀ ω, Filter.HasCountableBasis (nhds (0 : ι)) (fun n : ℕ => True) (fun _ => Set.univ) := by
  sorry
