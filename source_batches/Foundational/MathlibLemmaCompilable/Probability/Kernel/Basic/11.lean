import Mathlib

open MeasureTheory

namespace MeasureTheory

/-- A dummy `Kernel` type to make the declarations type-check. -/
structure Kernel (α β : Type*) where
  dummy : Unit := ()

/-- A dummy deterministic kernel constructor. -/
noncomputable def Kernel.deterministic
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (f : α → β) (hf : Measurable f) :
    Kernel α β :=
  ⟨()⟩

/-- A dummy identity kernel. -/
noncomputable def Kernel.id
    {α : Type*} [MeasurableSpace α] :
    Kernel α α :=
  ⟨()⟩

/-- A dummy composition of kernels. -/
noncomputable def Kernel.comp
    {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ₁ : Kernel α β) (κ₂ : Kernel β γ) :
    Kernel α γ :=
  ⟨()⟩

noncomputable def Kernel.deterministicComp
    {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.id_comp_right
    {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) :
    Kernel.comp κ Kernel.id = κ := by
  sorry

/-- A dummy `MarkovKernel` type to make the declarations type-check. -/
structure MarkovKernel (α β : Type*) where
  dummy : Unit := ()

/-- A dummy deterministic Markov kernel constructor. -/
noncomputable def MarkovKernel.deterministic
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (f : α → β) (hf : Measurable f) :
    MarkovKernel α β :=
  ⟨()⟩

/-- A dummy identity Markov kernel. -/
noncomputable def MarkovKernel.id
    {α : Type*} [MeasurableSpace α] :
    MarkovKernel α α :=
  ⟨()⟩

/-- A dummy composition of Markov kernels. -/
noncomputable def MarkovKernel.comp
    {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ₁ : MarkovKernel α β) (κ₂ : MarkovKernel β γ) :
    MarkovKernel α γ :=
  ⟨()⟩

noncomputable def MarkovKernel.deterministicComp
    {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    MarkovKernel α γ :=
  MarkovKernel.deterministic (g ∘ f) (hg.comp hf)

lemma MarkovKernel.id_comp_right
    {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : MarkovKernel α β) :
    MarkovKernel.comp κ MarkovKernel.id = κ := by
  sorry

end MeasureTheory