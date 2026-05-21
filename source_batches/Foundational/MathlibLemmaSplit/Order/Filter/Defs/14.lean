import Mathlib

lemma Filter.ker_join_subset {α} (F : Filter (Filter α)) :
    (Filter.join F).ker ⊆ ⋃ f ∈ F.sets, (f : Filter α).ker := by
  sorry
