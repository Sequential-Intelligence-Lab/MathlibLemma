import Mathlib

lemma groupHomology.of_trivial_rep_inj
    {k G : Type _} [CommRing k] [Group G]
    {M N : ModuleCat k} {f : M ⟶ N} (n : ℕ)
    (hf : Function.Injective f) :
    Function.Injective
      (groupHomology.map (MonoidHom.id G)
        ((Rep.trivial k G).map f) n) := by
  sorry
