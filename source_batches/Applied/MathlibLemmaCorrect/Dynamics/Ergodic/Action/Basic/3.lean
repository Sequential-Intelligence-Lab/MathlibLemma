import Mathlib

/-- Additive version: in an ergodic additive action, a measurable a.e.-invariant
function to a finite type is a.s. constant. -/
lemma ergodicVAdd_ae_eq_const_of_discrete_codomain
    {G α β : Type*} [VAdd G α] [MeasurableSpace α]
    [MeasureSpace α] (μ : Measure α := by volume_tac)
    [ErgodicVAdd G α μ] [MeasurableSpace β] [Fintype β]
    [DecidableEq β] {f : α → β}
    (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g +ᵥ x) =ᵐ[μ] f) :
    ∃ b : β, f =ᵐ[μ] fun _ => b := by
  sorry
