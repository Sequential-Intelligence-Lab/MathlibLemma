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
/-- If a probability measure on a compact metric space is ergodic for a continuous map,
then every continuous invariant function is constant. -/
lemma Ergodic.const_of_continuous_invariant
    {α : Type*} [TopologicalSpace α] [CompactSpace α]
    [MetrizableSpace α] {μ : Measure α} [IsProbabilityMeasure μ]
    {f : α → α} (hf_cont : Continuous f)
    (hf : Ergodic f μ)
    {g : α → ℝ} (hg_cont : Continuous g)
    (h_invar : g ∘ f = g) :
    ∃ c : ℝ, ∀ x, g x = c :=
by
  sorry
