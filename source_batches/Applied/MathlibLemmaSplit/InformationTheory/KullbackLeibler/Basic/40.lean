import Mathlib

/-- KL divergence of posterior vs prior is given by a mutual information integral. -/
lemma InformationTheory.klDiv_posterior_prior_eq_mutualInformation
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure (α × β))
    [InformationTheory.IsFiniteMeasure μ] :
    ∫ a, (InformationTheory.klDiv
      (Measure.condKernel μ a)
      μ.snd).toReal ∂μ.fst
      = (ProbabilityTheory.mutualInformation μ.fst μ.snd μ).toReal := by
  sorry
