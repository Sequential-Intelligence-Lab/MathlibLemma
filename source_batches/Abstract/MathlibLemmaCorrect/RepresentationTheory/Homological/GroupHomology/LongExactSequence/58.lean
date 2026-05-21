import Mathlib

lemma groupHomology.δ_compat_with_change_of_group
    {k G H : Type _} [CommRing k] [Group G] [Group H]
    (φ : G →* H)
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    groupHomology.map φ (𝟙 _) (n + 1) ≫
      groupHomology.δ
        (X := X.map (Rep.map φ)) (k := k) (G := H)
        (by admit : ShortExact _) (n + 1) n rfl =
    groupHomology.δ hX (n + 1) n rfl ≫
      groupHomology.map φ (𝟙 _) n := by
  sorry
