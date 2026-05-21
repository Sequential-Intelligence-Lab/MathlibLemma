import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma support_sub_eq_union_support {α} [AddGroup α] (f g : ι → α) :
    Function.support (fun i => f i - g i) ⊆
      Function.support f ∪ Function.support g := by
  intro i hi
  -- Rewrite membership in the support of (f - g)
  have hdiff : f i - g i ≠ 0 := by
    simpa [Function.support] using hi
  -- Show that at least one of f i or g i is nonzero
  have hfg : f i ≠ 0 ∨ g i ≠ 0 := by
    by_contra h
    push_neg at h
    rcases h with ⟨hf, hg⟩
    apply hdiff
    simp [hf, hg]
  -- Use this to conclude membership in the union of supports
  rcases hfg with hf | hg
  · left
    simpa [Function.support, hf]
  · right
    simpa [Function.support, hg]

/-! ### Finset / Fintype -/
