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
/-- If `f` is ergodic and `g` is measure-preserving and commutes with `f`, then
`g` sends almost every `f`-invariant set to itself. -/
lemma Ergodic.ae_invariant_image_eq
    {f g : α → α} {μ : Measure α}
    (hf : Ergodic f μ) (hg : MeasurePreserving g μ μ)
    (hcomm : g ∘ f = f ∘ g)
    {s : Set α} (hs : MeasurableSet s)
    (h_inv : f ⁻¹' s = s) :
    g ⁻¹' s =ᵐ[μ] s :=
by
  sorry
