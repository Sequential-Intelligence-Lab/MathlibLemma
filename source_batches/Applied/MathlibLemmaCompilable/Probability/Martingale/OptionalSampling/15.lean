import Mathlib

open scoped Classical

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

lemma IsStoppingTime.min_le_left
    [LinearOrder ι] {ℱ : MeasureTheory.Filtration ι m} {τ σ : Ω → WithTop ι}
    (hτ : MeasureTheory.IsStoppingTime ℱ τ)
    (hσ : MeasureTheory.IsStoppingTime ℱ σ) :
    ∀ ω, min (τ ω) (σ ω) ≤ τ ω := by
  sorry