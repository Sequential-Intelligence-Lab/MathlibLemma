import Mathlib

/-- Jensen-type inequality for `klFun` under RN-derivatives. -/
lemma InformationTheory.klFun_Jensen_rnDeriv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (hμν : μ ≪ ν)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klFun (μ.real Set.univ / ν.real Set.univ)
      ≤ (1 / ν.real Set.univ) *
        (InformationTheory.klDiv μ ν).toReal := by
  sorry
