import Mathlib

lemma Filter.mem_of_ker_subset {α} (f : Filter α) {s : Set α}
    (hker : f.ker ⊆ s) :
    s ∈ f := by
  sorry
