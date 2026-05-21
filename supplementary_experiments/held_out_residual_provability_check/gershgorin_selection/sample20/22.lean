import Mathlib

lemma Finset.sup_le_sup_erase_fixed
    {ι β : Type*} [DecidableEq ι] [LinearOrder β] [OrderBot β]
    {s : Finset ι} {f : ι → β} {i : ι} :
    s.sup f ≤ (s.erase i).sup f ⊔ f i := by
  by_cases hi : i ∈ s
  · rw [← Finset.insert_erase hi, Finset.sup_insert]
    · simpa [sup_comm]
    · simp
  · simpa [Finset.erase_eq_of_not_mem hi] using (le_sup_left : s.sup f ≤ s.sup f ⊔ f i)
