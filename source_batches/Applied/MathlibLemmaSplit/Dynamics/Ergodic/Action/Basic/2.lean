import Mathlib

/-- In an ergodic scalar action, a measurable a.e.-invariant function to a discrete
type is almost surely constant. -/
lemma ergodicSMul_ae_eq_const_of_discrete_codomain
    {G α β : Type*} [SMul G α] [MeasurableSpace α]
    [MeasureSpace α] (μ : Measure α := by volume_tac)
    [ErgodicSMul G α μ] [MeasurableSpace β] [Fintype β]
    [DecidableEq β] {f : α → β}
    (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∃ b : β, f =ᵐ[μ] fun _ => b := by
  sorry
