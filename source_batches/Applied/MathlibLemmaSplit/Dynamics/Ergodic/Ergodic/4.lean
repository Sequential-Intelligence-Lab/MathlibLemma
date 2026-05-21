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
/-- Ergodicity is preserved under `Subtype.val` for an invariant measurable subset on a probability space. -/
lemma Ergodic.subtype_val
    {f : α → α} {μ : Measure α} [IsFiniteMeasure μ]
    (hf : Ergodic f μ) {s : Set α} (hs : MeasurableSet s)
    (h_inv : f ⁻¹' s = s) (hpos : μ s ≠ 0) :
    Ergodic (fun x : s => ⟨f x, by simpa [Subtype.coe_prop] using congrArg (fun t => x.val ∈ t) ?_⟩)
      (μ.restrict s) :=
by
  have := h_inv
  sorry
