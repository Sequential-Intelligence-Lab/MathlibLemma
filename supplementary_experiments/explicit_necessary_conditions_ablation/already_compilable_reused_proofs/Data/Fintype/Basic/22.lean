import Mathlib

lemma Fintype.card_pfun_prop (p : Prop) [Decidable p] (α : p → Type*) [∀ hp, Fintype (α hp)] :
    Fintype.card (∀ hp : p, α hp) =
      if h : p then Fintype.card (α h) else 1 := by
  classical
  by_cases h : p
  · let e : (∀ hp : p, α hp) ≃ α h :=
      { toFun := fun f => f h
        invFun := fun a hp => by
          have hh : hp = h := Subsingleton.elim _ _
          cases hh
          exact a
        left_inv := by
          intro f
          funext hp
          have hh : hp = h := Subsingleton.elim _ _
          cases hh
          rfl
        right_inv := by
          intro a
          rfl }
    simpa [h] using Fintype.card_congr e
  · have hcard : Fintype.card (∀ hp : p, α hp) = 1 := by
      refine Fintype.card_eq_one_iff.mpr ?_
      refine ⟨fun hp => False.elim (h hp), ?_⟩
      intro g
      funext hp
      exact False.elim (h hp)
    simpa [h] using hcard
