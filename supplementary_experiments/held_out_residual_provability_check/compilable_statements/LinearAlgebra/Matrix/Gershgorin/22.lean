import Mathlib

lemma Finset.sup_le_sup_erase_fixed
    {ι β : Type*} [DecidableEq ι] [LinearOrder β] [OrderBot β]
    {s : Finset ι} {f : ι → β} {i : ι} :
    s.sup f ≤ (s.erase i).sup f ⊔ f i := by
  sorry