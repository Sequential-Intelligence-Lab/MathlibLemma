import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.comapRight_restrict {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ : Kernel α β) {f : γ → β} (hf : MeasurableEmbedding f)
    {s : Set β} (hs : MeasurableSet s) :
    (Kernel.comapRight κ hf).restrict (hf.measurableSet_image.mpr hs) =
      Kernel.comapRight (κ.restrict hs) hf := by
  sorry
