import Mathlib

-- 3. Properties of `map` on homology

lemma groupHomology.map_injective_of_mono
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)
    (hf : Function.Injective f) (hφ : Mono φ) (n : ℕ) :
    Mono (groupHomology.map f φ n) := by
  sorry
