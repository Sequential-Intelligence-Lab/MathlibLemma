import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology

lemma Bornology.isBounded_diff_finite [Bornology α] {s t : Set α}
    (hs : IsBounded s) (ht : t.Finite) :
    IsBounded (s \ t) := by
  -- `s \ t` is a subset of `s`, and boundedness is monotone under subsets.
  refine hs.subset ?_
  intro x hx
  -- `hx : x ∈ s \ t` is a pair `⟨hx_s, hx_not_t⟩`
  exact hx.1
