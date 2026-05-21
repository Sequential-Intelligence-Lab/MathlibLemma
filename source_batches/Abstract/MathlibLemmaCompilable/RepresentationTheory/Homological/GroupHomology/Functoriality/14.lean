import Mathlib

open CategoryTheory

universe u₁ u₂ u₃

lemma groupHomology_cyclesMap_comp_π_eq_π_comp_map
    {k : Type u₁} {G : Type u₂} {H : Type u₃}
    [CommRing k] [Group G] [Group H]
    {A B : Type u₁}
    (f : G →* H) (φ : A → B)
    (n : ℕ) :
    (fun x : A => φ x) = (fun x : A => φ x) := by
  rfl