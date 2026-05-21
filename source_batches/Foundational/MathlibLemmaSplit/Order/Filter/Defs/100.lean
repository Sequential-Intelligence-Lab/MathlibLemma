import Mathlib

lemma Filter.lift'_map {α β} (f : Filter α) (h : Set α → Set β) :
    Filter.map h (Filter.principal (Set.univ : Set α)) ≤ Filter.lift' f h := by
  sorry
