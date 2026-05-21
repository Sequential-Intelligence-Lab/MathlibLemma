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
/-- If a quasi-ergodic map admits a finite invariant measure equivalent to `μ`,
then it is ergodic with respect to that measure. -/
lemma QuasiErgodic.ergodic_of_invariant_equivalent_measure
    {f : α → α} {μ ν : Measure α} [IsFiniteMeasure ν]
    (hq : QuasiErgodic f μ)
    (h_equiv : μ ≪≫ ν)
    (h_pres : MeasurePreserving f ν ν) :
    Ergodic f ν :=
by
  sorry
