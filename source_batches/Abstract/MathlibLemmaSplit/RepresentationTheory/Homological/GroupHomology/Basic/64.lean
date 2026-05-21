import Mathlib

lemma groupHomology.groupHomology_exact_of_exact_functor
    {k G : Type*} [CommRing k] [Group G]
    (F : Rep k G ⥤ Rep k G)
    (hF : ∀ {X Y}, Mono (F.map _) → Exact (F.map _) (F.map _))
    (A : Rep k G) (n : ℕ) :
    IsExact (groupHomology.map (k:=k) (G:=G) (F.map (𝟙 A)) n)
      (groupHomology.map (k:=k) (G:=G) (F.map (𝟙 A)) (n+1)) := by
  sorry
