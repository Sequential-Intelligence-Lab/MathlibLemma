import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.sum_const_restrict {α β ι : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable ι]
    (μ : ι → Measure β) {s : Set β} (hs : MeasurableSet s) :
    (Kernel.sum (fun n => Kernel.const α (μ n))).restrict hs =
      Kernel.const α ((Measure.sum μ).restrict s) := by
  sorry
