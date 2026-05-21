import Mathlib

/-- A non-constant measurable function that is G-invariant under an ergodic action
cannot exist (for countable codomain). -/
lemma ergodicSMul_no_nontrivial_invariant_measurable_fun
    {G α β : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    [MeasurableSpace β] [Countable β] [DecidableEq β]
    {f : α → β} (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    (∃ b, f =ᵐ[μ] fun _ => b) := by
  sorry
