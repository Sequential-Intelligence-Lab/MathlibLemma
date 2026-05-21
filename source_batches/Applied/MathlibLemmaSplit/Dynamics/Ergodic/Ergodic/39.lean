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
/-- If `f` is ergodic and `μ` is a probability measure, the support of any
invariant probability measure absolutely continuous with respect to `μ`
is almost surely the whole space. -/
lemma Ergodic.support_of_invariant_ac_prob
    {f : α → α} {μ ν : Measure α}
    [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (hf : Ergodic f μ)
    (h_ac : ν ≪ μ)
    (h_pres : MeasurePreserving f ν ν) :
    μ (ν.supportᶜ) = 0 :=
by
  sorry
