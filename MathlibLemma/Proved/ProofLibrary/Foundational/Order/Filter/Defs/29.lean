import Mathlib

lemma Filter.principal_injective {α} :
    Function.Injective (Filter.principal : Set α → Filter α) := by
  intro s t h
  apply Set.Subset.antisymm
  · -- show s ⊆ t
    have ht : t ∈ (Filter.principal t : Filter α) := by simp
    have ht' : t ∈ (Filter.principal s : Filter α) := by
      simpa [h] using ht
    -- from t ∈ principal s we get s ⊆ t
    simpa [Filter.mem_principal] using ht'
  · -- show t ⊆ s
    have hs : s ∈ (Filter.principal s : Filter α) := by simp
    have hs' : s ∈ (Filter.principal t : Filter α) := by
      simpa [h] using hs
    -- from s ∈ principal t we get t ⊆ s
    simpa [Filter.mem_principal] using hs'
