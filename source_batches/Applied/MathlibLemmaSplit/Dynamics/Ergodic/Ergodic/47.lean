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
/-- For an ergodic transformation on a probability space, any invariant
random variable with values in a finite type is almost surely constant. -/
lemma Ergodic.ae_const_of_invariant_fintype
    {f : α → α} {μ : Measure α} [IsProbabilityMeasure μ]
    (hf : Ergodic f μ)
    {β : Type*} [Fintype β] [MeasurableSingletonClass β]
    {g : α → β} (hg : Measurable g)
    (h_invar : g ∘ f = g) :
    ∃ c : β, g =ᵐ[μ] fun _ => c :=
by
  sorry
