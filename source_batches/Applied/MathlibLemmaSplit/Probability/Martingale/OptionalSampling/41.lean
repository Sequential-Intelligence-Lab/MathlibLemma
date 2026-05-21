import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma condexp_stoppedValue_indicator
    [LinearOrder ι] {ℱ : Filtration ι m} {f : ι → Ω → E}
    {τ : Ω → WithTop ι} (hτ : IsStoppingTime ℱ τ)
    {A : Set Ω} (hA : MeasurableSet A) :
    μ[(A.indicator (stoppedValue f τ)) | hτ.measurableSpace]
      =ᵐ[μ] A.indicator (μ[stoppedValue f τ | hτ.measurableSpace]) := by
  sorry
