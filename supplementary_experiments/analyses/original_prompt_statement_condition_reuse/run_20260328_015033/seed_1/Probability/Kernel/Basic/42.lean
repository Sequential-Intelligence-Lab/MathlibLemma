import Mathlib

open MeasureTheory

noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    MeasureTheory.Kernel α γ :=
  MeasureTheory.Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.restrict_inter {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : MeasureTheory.Kernel α β) {s t : Set β}
    (hs : MeasurableSet s) (ht : MeasurableSet t) :
    (κ.restrict hs).restrict ht =
      κ.restrict (hs.inter ht) := by
  sorry