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
/-- If `f` is ergodic and `μ` is a probability measure, then typical orbits
equidistribute according to `μ`. -/
lemma Ergodic.orbit_equidistribution
    {f : α → α} {μ : Measure α} [IsProbabilityMeasure μ]
    (hf : Ergodic f μ)
    {g : α → ℝ} (hg : Continuous g)
    (hg_bdd : ∃ M, ∀ x, ‖g x‖ ≤ M) :
    ∀ᵐ x ∂μ, Filter.Tendsto (fun n : ℕ =>
      (∑ k in Finset.range (n+1), g (f^[k] x)) / (n+1))
      Filter.atTop
      (Filter.const (∫ x, g x ∂μ)) :=
by
  sorry
