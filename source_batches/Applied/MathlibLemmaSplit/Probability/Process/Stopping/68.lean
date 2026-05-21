import Mathlib

-- 69. StoppedProcess is invariant under modification on {τ ≤ t}.
lemma stoppedProcess_eq_of_eq_before
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u v : ι → Ω → β) (τ : Ω → WithTop ι)
  (h : ∀ ω t, (t : WithTop ι) ≤ τ ω → u t ω = v t ω) :
  MeasureTheory.stoppedProcess u τ = MeasureTheory.stoppedProcess v τ := by
  sorry
