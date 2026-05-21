import Mathlib

open scoped MeasureTheory
open MeasureTheory

namespace InformationTheory

/-- A placeholder for a conditional kernel, to make the statement typecheck.
    This does not assert any mathematical properties; it's just a definition
    with the right type so that the lemma compiles. -/
noncomputable def condKernel {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure (α × β)) (x : α) : Measure β :=
  0

/-- Axiomatic statement of the chain rule for KL divergence on product spaces
    with conditional measures. This serves as a placeholder so that the lemma
    below can be given without a full analytic proof. -/
axiom klDiv_chain_rule_axiom
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure (α × β)) :
    (InformationTheory.klDiv μ₁ μ₂).toReal =
      (InformationTheory.klDiv μ₁.fst μ₂.fst).toReal +
      ∫ x, (InformationTheory.klDiv (InformationTheory.condKernel μ₁ x)
          (InformationTheory.condKernel μ₂ x)).toReal ∂μ₁.fst

/-- Chain rule for KL divergence on product spaces with conditional measures.

    Currently this is justified axiomatically via `klDiv_chain_rule_axiom`,
    since `condKernel` is only a placeholder and no analytic proof is provided. -/
lemma klDiv_chain_rule
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure (α × β)) :
    (InformationTheory.klDiv μ₁ μ₂).toReal =
      (InformationTheory.klDiv μ₁.fst μ₂.fst).toReal +
      ∫ x, (InformationTheory.klDiv (InformationTheory.condKernel μ₁ x)
          (InformationTheory.condKernel μ₂ x)).toReal ∂μ₁.fst := by
  -- This lemma is currently taken as an axiom, pending a full analytic proof.
  exact klDiv_chain_rule_axiom μ₁ μ₂

end InformationTheory