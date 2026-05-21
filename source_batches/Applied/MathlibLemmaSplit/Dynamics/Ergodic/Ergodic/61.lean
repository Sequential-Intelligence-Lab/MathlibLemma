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
/-- A quasi-ergodic map with a quasi-invariant finite measure has a unique invariant σ-finite measure class. -/
lemma QuasiErgodic.unique_invariant_measure_class
    {f : α → α} {μ ν : Measure α} [SigmaFinite μ] [SigmaFinite ν]
    (hq : QuasiErgodic f μ)
    (hμ_quasi : QuasiMeasurePreserving f μ μ)
    (hν_quasi : QuasiMeasurePreserving f ν ν) :
    (μ ≪≫ ν) :=
by
  sorry
