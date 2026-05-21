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
/-- If `f` is pre-ergodic and `g` is a measurable map commuting with `f`,
then `g` is almost everywhere constant on any invariant set of positive finite measure. -/
lemma PreErgodic.ae_const_on_invariant_set_of_commute
    {f : α → α} {μ : Measure α} (hf : PreErgodic f μ)
    {g : α → β} (hg : Measurable g)
    (hcomm : ∀ x, g (f x) = g x)
    {s : Set α} (hs : MeasurableSet s)
    (h_inv : f ⁻¹' s = s) (hpos : μ s ≠ 0) (hfin : μ s ≠ ∞) :
    ∃ c : β, ∀ᵐ x ∂μ.restrict s, g x = c :=
by
  sorry
