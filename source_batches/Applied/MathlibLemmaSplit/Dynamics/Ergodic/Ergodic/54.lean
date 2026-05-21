import Mathlib


variable {α β γ δ G H : Type*}
variable {mα : MeasurableSpace α} {mβ : MeasurableSpace β} {mγ : MeasurableSpace γ}
variable {mδ : MeasurableSpace δ} {μ μ₁ μ₂ ν : Measure α} {νβ : Measure β}
variable {f g h : α → α} {T S : Set α}
variable {φ : α → β} {ψ : β → α}
variable {fβ : β → β} {fγ : γ → γ}
variable {eα : α ≃ᵐ α} {eβ : β ≃ᵐ β}

/-!
  Additional speculative lemmas about `PreErgodic`, `Ergodic`, `QuasiErgodic`
  and their interaction with other measure-theoretic structures.
-/

open MeasureTheory
/-- If `f` is ergodic and preserves a finite measure, then the only invariant
probability measure absolutely continuous with respect to `μ` is the normalized `μ`. -/
lemma Ergodic.unique_ac_invariant_probability
    {f : α → α} {μ ν : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ)
    (hν_proba : IsProbabilityMeasure ν)
    (h_ac : ν ≪ μ)
    (h_pres : MeasurePreserving f ν ν) :
    ν = (μ / μ univ.toReal) :=
by
  sorry
