import Mathlib

noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    ProbabilityTheory.Kernel α γ :=
  ProbabilityTheory.Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.restrict_restrict_subset {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : ProbabilityTheory.Kernel α β) {s t : Set β}
    (hs : MeasurableSet s) (ht : MeasurableSet t)
    (hst : s ⊆ t) :
    (κ.restrict hs).restrict ht = κ.restrict hs := by
  classical
  -- Kernel extensionality: reduce to equality of measures on measurable sets
  ext a u hu
  -- Use the definitions of kernel restriction and measure restriction,
  -- and simplify the set intersections using `hst : s ⊆ t`.
  simp [ProbabilityTheory.Kernel.restrict,
       hu, hs, ht,
       Set.inter_assoc, Set.inter_left_comm, Set.inter_comm,
       Set.inter_eq_left.mpr hst]