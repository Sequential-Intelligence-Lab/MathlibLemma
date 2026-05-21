import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.boolKernel_piecewise {α : Type*}
    [MeasurableSpace α]
    {μ ν : Measure α} {s : Set Bool} :
    Kernel.piecewise (by infer_instance : MeasurableSet s)
      (Kernel.boolKernel μ ν) (Kernel.boolKernel ν μ) =
      Kernel.boolKernel μ ν := by
  sorry
