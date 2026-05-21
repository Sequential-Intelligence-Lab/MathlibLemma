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
/-- If `f` is ergodic with respect to a probability measure and
`g` is a measurable function invariant under `f`, then `g` is almost everywhere constant. -/
lemma Ergodic.ae_const_of_invariant
    {f : α → α} {μ : Measure α} [IsProbabilityMeasure μ]
    (hf : Ergodic f μ) {g : α → β} [MeasurableSingletonClass β]
    (hg : Measurable g)
    (h_invar : g ∘ f = g) :
    ∃ c : β, g =ᵐ[μ] fun _ => c :=
by
  sorry
