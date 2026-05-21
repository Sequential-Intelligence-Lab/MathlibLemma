import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.deterministic_mk {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {f : α → β} (hf : Measurable f) :
    (Kernel.deterministic f hf : Kernel α β) =
      ⟨fun a => Measure.dirac (f a),
        by
          refine Measure.measurable_of_measurable_coe _ ?_⟩ := by
  sorry
