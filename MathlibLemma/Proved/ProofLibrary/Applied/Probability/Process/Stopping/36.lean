import Mathlib

-- 37. Stopped process of scalar multiple.
lemma stoppedProcess_smul
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  [SMul ℝ β]
  (c : ℝ) (u : ι → Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun i ω => c • u i ω) τ
    =
  fun i ω => c • MeasureTheory.stoppedProcess u τ i ω := by
  -- pointwise function extensionality
  funext i ω
  classical
  -- case split on the defining condition of `stoppedProcess`
  by_cases h : ((i : WithTop ι) ≤ τ ω)
  · simp [MeasureTheory.stoppedProcess, h, smul_ite]
  · simp [MeasureTheory.stoppedProcess, h, smul_ite]
