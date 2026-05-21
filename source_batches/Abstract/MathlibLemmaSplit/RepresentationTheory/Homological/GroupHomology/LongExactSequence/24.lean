import Mathlib

lemma groupHomology.map_induction_resriction
    {k G H : Type _} [CommRing k] [Group G] [Group H]
    (φ : G →* H) (M : Rep k G) (n : ℕ) :
    groupHomology ((Rep.map φ).obj M) n ⟶
      groupHomology M n := by
  sorry
