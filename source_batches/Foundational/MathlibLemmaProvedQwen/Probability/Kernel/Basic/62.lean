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
  rintro ⟨κ', hκ_eq, hκ'_markov⟩
  use κ'
  constructor
  · exact MeasureTheory.ae_eq_trans (MeasureTheory.ae_eq_symm h) hκ_eq
  · exact hκ'_markov