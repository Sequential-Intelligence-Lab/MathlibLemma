import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open scoped MeasureTheory
open MeasureTheory ProbabilityTheory

noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.exists_ae_eq_isMarkovKernel_unique {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α}
    {κ η : Kernel α β}
    (hκ : ∀ᵐ a ∂μ, IsProbabilityMeasure (κ a))
    (hη : ∀ᵐ a ∂μ, IsProbabilityMeasure (η a))
    (h : κ =ᵐ[μ] η) :
    (∃ κ' : Kernel α β, κ =ᵐ[μ] κ' ∧ IsMarkovKernel κ') →
      (∃ η' : Kernel α β, η =ᵐ[μ] η' ∧ IsMarkovKernel η') := by
  intro h1
  rcases h1 with ⟨κ', hk1, hk2⟩
  refine ⟨κ', ?_, hk2⟩
  have h2 : η =ᵐ[μ] κ' := by
    have h3 : κ =ᵐ[μ] η := h
    have h4 : κ =ᵐ[μ] κ' := hk1
    have h5 : η =ᵐ[μ] κ' := by
      filter_upwards [h3, h4] with a h6 h7
      · -- For a given a, if κ a = η a and κ a = κ' a, then η a = κ' a
        have h8 : η a = κ' a := by
          calc
            η a = κ a := by rw [h6]
            _ = κ' a := by rw [h7]
        exact h8
    exact h5
  exact h2