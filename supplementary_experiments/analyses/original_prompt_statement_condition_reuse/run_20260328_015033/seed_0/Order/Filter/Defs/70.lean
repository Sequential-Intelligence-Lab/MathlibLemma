import Mathlib

lemma Filter.eventuallyLE_of_forall {α β} [Preorder β] {l : Filter α}
    {f g : α → β}
    (h : ∀ x, f x ≤ g x) :
    f ≤ᶠ[l] g := by
  sorry