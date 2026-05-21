import Mathlib


-- Lemmas about stopping times, filtrations, and conditional expectations
-- inspired by the optional sampling theorem file, martingales, and their
-- interaction with other topics. All lemmas are stated without proofs.

variable {Ω E F ι ι' α β γ : Type*}
variable {m m1 m2 : MeasurableSpace Ω}
variable {μ ν : Measure Ω}
variable [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]
lemma stoppedValue_expectation_lim
    [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] {ℱ : Filtration ι m}
    {f : ι → Ω → ℝ} (hmg : Martingale f ℱ μ)
    {τn : ℕ → Ω → WithTop ι} (hτn : ∀ n, IsStoppingTime ℱ (τn n))
    (hmono : ∀ n ω, τn n ω ≤ τn (n+1) ω)
    (hlimit : ∀ ω, (⨆ n, τn n ω) < ⊤) :
    Tendsto (fun n => ∫ ω, stoppedValue f (τn n) ω ∂μ)
      atTop
      (𝓝 (∫ ω, stoppedValue f (fun ω => sSup (Set.range fun n => τn n ω)) ω ∂μ)) := by
  sorry
