import Mathlib

/-- In an ergodic action, any invariant measurable function with values in
a separable metric space is essentially constant on each connected component
of its essential range. -/
lemma ergodicSMul_ae_component_const
    {G α β : Type*} [SMul G α] [MeasurableSpace α]
    [TopologicalSpace β] [MeasurableSpace β]
    [SecondCountableTopology β] [T1Space β]
    (μ : Measure α) [ErgodicSMul G α μ]
    {f : α → β} (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∀ C ∈ ConnectedComponents (essRange f μ),
      ∃ b ∈ C, f =ᵐ[μ] fun _ => b := by
  sorry
