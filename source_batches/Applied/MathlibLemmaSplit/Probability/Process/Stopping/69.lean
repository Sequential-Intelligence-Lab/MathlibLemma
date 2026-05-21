import Mathlib

-- 70. StoppedProcess equals original process on {t ≤ τ}.
lemma stoppedProcess_eq_on_le
  {Ω ι β : Type*} [LinearOrder ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι) (t : ι) :
  {ω | (t : WithTop ι) ≤ τ ω}.Pairwise fun x y =>
    MeasureTheory.stoppedProcess u τ t x = u t x := by
  sorry
