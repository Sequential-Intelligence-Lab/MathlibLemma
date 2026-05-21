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
/-- A quasi-ergodic map on a probability space has trivial Kolmogorov 0-1 law
for the tail sigma-algebra associated to an i.i.d. process with that map as shift. -/
lemma QuasiErgodic.kolmogorov_zero_one_for_shift
    {α : Type*} [MeasurableSpace α]
    {μ : Measure α} [IsProbabilityMeasure μ]
    {f : α → α} (hq : QuasiErgodic f μ) :
    ∀ s ∈ (MeasureTheory.tailSigmaAlgebra f μ), μ s = 0 ∨ μ s = 1 :=
by
  sorry
