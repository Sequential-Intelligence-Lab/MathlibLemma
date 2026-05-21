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
/-- A quasi-ergodic map with a quasi-invariant probability measure has no
nontrivial almost invariant measurable partition into two sets. -/
lemma QuasiErgodic.no_nontrivial_ae_invariant_partition
    {f : α → α} {μ : Measure α} [IsProbabilityMeasure μ]
    (hq : QuasiErgodic f μ)
    {s : Set α} (hs : MeasurableSet s)
    (h_ae_inv : f ⁻¹' s =ᵐ[μ] s)
    (hpos : μ s ≠ 0) (hpos_compl : μ sᶜ ≠ 0) :
    False :=
by
  sorry
