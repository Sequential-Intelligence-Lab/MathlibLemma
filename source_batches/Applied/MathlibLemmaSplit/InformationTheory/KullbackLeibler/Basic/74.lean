import Mathlib

/-- Fano's inequality via KL divergence. -/
lemma InformationTheory.fano_inequality
    {α β : Type*} [Fintype α] [MeasurableSpace β]
    (μ : Measure (α × β))
    [InformationTheory.IsFiniteMeasure μ] :
    ProbabilityTheory.conditionalEntropy μ.fst μ.snd ≤
      ProbabilityTheory.mutualInformation μ.fst μ.snd μ
      + ENNReal.ofReal (Real.log (Fintype.card α - 1)) := by
  sorry
